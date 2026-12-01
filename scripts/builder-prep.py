#!/usr/bin/env python3
"""Readies a copy of a finished LFS disk to be the builder VM (BUILDER=lfs, see vm-common.sh).

Usage: python3 -I scripts/builder-prep.py <disk.qcow2>

The disk needs BLFS stage 1 (wget, OpenSSH). It boots with no window; this script logs in as root
on the serial port, with the password the book's chapter 8 sets (here "lfs"), and then:
  - root may log in over SSH with the builder's key, vm/ssh/id_ed25519, as on Debian. Only with a
    key: BLFS's OpenSSH page wrote "PermitRootLogin no", and here it becomes "prohibit-password".
    So the builder's helpers (vm-ssh.sh, build-push.sh, ...) work the same on both builders.
  - user lfs of BLFS stage 1 is removed: the book's chapter 4.3 makes its own user lfs on the
    builder (groupadd lfs, useradd ... lfs).
  - 8 GB of swap, as the Debian builder gets (vm-create.sh).
Then it powers the machine off. What the serial port showed goes to vm/builder-prep.log.
"""
import os
import re
import socket
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
VM = os.path.join(ROOT, 'vm')
disk = sys.argv[1]
key = open(os.path.join(VM, 'ssh', 'id_ed25519.pub'), encoding='utf-8').read().strip()
SERIAL = os.path.join(VM, 'builder-prep.sock')
if os.path.exists(SERIAL):
    os.unlink(SERIAL)
qemu = subprocess.Popen([
    'qemu-system-x86_64', '-name', 'lfs-builder-prep', '-machine', 'q35,accel=kvm',
    '-cpu', os.environ.get('VM_CPU_MODEL', 'host'),  # as in vm-common.sh
    '-smp', '2', '-m', '2G',
    '-drive', f'file={disk},if=virtio,format=qcow2,discard=unmap',
    '-nic', 'user,model=virtio-net-pci',
    '-display', 'none',
    '-serial', f'unix:{SERIAL},server,nowait',
])
log = open(os.path.join(VM, 'builder-prep.log'), 'w', encoding='utf-8', errors='replace')
sock = socket.socket(socket.AF_UNIX)
for _ in range(100):
    try:
        sock.connect(SERIAL)
        break
    except OSError:
        time.sleep(0.1)
sock.settimeout(1)
buf = ''
# Terminal control sequences are not text: dropped before matching (as in lfs-boot-test.py).
ESCAPES = re.compile(r'\x1b[\]P][^\x07\x1b]*(?:\x07|\x1b\\)|\x1b\[[0-?]*[ -/]*[@-~]|\x1b[()][0-9A-Za-z]|\x1b[78=>]')


def pump():
    global buf
    try:
        data = sock.recv(65536)
    except TimeoutError:
        return
    if data:
        text = data.decode('utf-8', 'replace').replace('\r', '')
        log.write(text)
        log.flush()
        buf = ESCAPES.sub('', buf + text)
    else:
        time.sleep(0.1)  # the port is closed: QEMU is exiting


def expect(pattern, timeout):
    """Waits for the pattern; returns the text before it and the match."""
    global buf
    deadline = time.time() + timeout
    while time.time() < deadline:
        m = re.search(pattern, buf)
        if m:
            out = buf[:m.start()]
            buf = buf[m.end():]
            return out, m
        if qemu.poll() is not None:
            sys.exit(f'qemu exited while waiting for {pattern!r}')
        pump()
    qemu.kill()
    sys.exit(f'timeout waiting for {pattern!r}; last output:\n{buf[-1500:]}')


def send(line):
    sock.sendall((line + '\n').encode())


def run(command, timeout=300):
    """Runs a command in root's shell and stops this script if it fails. The echo of the command
    holds "PREP-RC=$?" with no digits, so only the real answer matches."""
    global buf
    buf = ''
    send(f'{command}; echo "PREP-RC=$?"')
    out, m = expect(r'PREP-RC=(\d+)\n', timeout)
    print(f'$ {command}')
    answer = out.split('\n', 1)[1] if '\n' in out else ''
    if answer.strip():
        print(answer.rstrip())
    if m[1] != '0':
        qemu.kill()
        sys.exit(f'failed with exit code {m[1]}')


start = time.time()
expect(r'login: ', 300)
print(f'login prompt on the serial port after {time.time() - start:.0f}s')
send('root')
expect(r'Password: ', 30)
send('lfs')
time.sleep(2)
# No history file: the key would stay in it. No "!" history expansion in the commands below.
send("unset HISTFILE; set +H; export PS1='PREP# ' TERM=dumb PAGER=cat SYSTEMD_PAGER=cat")
expect(r'\nPREP# ', 30)

run(f"install -d -m 700 /root/.ssh && echo '{key}' > /root/.ssh/authorized_keys && "
    "chmod 600 /root/.ssh/authorized_keys")
run("sed -i 's/^PermitRootLogin no$/PermitRootLogin prohibit-password/' /etc/ssh/sshd_config && "
    "grep -x 'PermitRootLogin prohibit-password' /etc/ssh/sshd_config")
# userdel also removes the group lfs, if nobody else is in it; groupdel is for the other case.
run('if id lfs >/dev/null 2>&1; then userdel -r lfs; fi; '
    'if getent group lfs >/dev/null; then groupdel lfs; fi; '
    'if id lfs >/dev/null 2>&1 || getent group lfs; then false; fi')
run("[ -e /swapfile ] || { fallocate -l 8G /swapfile && chmod 600 /swapfile && mkswap /swapfile && "
    "echo '/swapfile none swap sw 0 0' >> /etc/fstab; }; grep -x '/swapfile none swap sw 0 0' /etc/fstab")
run('sync')
send('poweroff')
# Keep reading the serial port while the system shuts down. If nobody reads it, the port's buffer
# fills up and the kernel waits on every character it prints there (README, «Сбои»).
stop = time.time()
while qemu.poll() is None and time.time() - stop < 300:
    pump()
if qemu.poll() is None:
    # README, «Сбои»: now and then the shutdown hangs; the data is on the disk after sync.
    print('the machine did not power off in 5 minutes: stopping it')
    qemu.kill()
    qemu.wait()
else:
    print(f'clean power-off after {time.time() - stop:.0f}s')
print(f'the builder is ready, {time.time() - start:.0f}s')
