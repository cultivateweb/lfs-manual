#!/usr/bin/env python3
"""Boots the finished LFS disk with no window and checks it through the serial port.

Usage: python3 -I scripts/lfs-boot-test.py [--blfs | --fw | --x | --xfce | --volman | --gnome]
  --blfs  also check what BLFS stage 1 added: certificates, https downloads, sudo, and SSH
          logins from this laptop. The serial log then goes to blfs/logs/boot-serial.log.
  --fw    the same, and also the firewall of BLFS stage 2: a test server inside the system must
          answer there, but not to this laptop, and the firewall must log the attempt.
          The serial log then goes to blfs/logs/boot-serial-stage2.log.
  --x     the same, and also the graphics of BLFS stage 3: the book's test of Xorg. User lfs logs
          in on the screen, types startx, and the window manager twm must come up with its
          xterm windows and xclock. The picture of the screen goes to blfs/logs/screen-x.png, the
          serial log to blfs/logs/boot-serial-stage3.log.
  --xfce  the checks of --x before the login, git and Rust of BLFS stage 4, and the Xfce desktop
          of stage 5 instead of twm: user lfs logs in on the screen and types the book's commands
          from "Starting Xfce4" (page xfce4-session). The picture goes to blfs/logs/screen-xfce.png,
          the serial log to blfs/logs/boot-serial-stage5.log.
  --volman  the checks of --xfce, and also BLFS stage 6: the new kernel's options, GnuPG, GTK 4, the
          Vulkan driver of Mesa, PipeWire, UDisks and thunar-volman. In the desktop a GTK 4 program
          starts, and a USB stick is plugged into the machine (through QEMU's monitor). User lfs has
          switched on what thunar-volman's settings call "Mount removable drives when hot-plugged"
          and "Browse removable media when inserted": the stick must be mounted by it and opened in
          Thunar. The picture goes to blfs/logs/screen-volman.png, the serial log to
          blfs/logs/boot-serial-stage6.log.
  --gnome the checks of --fw, and also BLFS stages 7 and 8, GNOME: NetworkManager runs the network,
          the new kernel's options, GDM shows its login screen. User lfs logs in there, as a
          person would, and GNOME starts on Wayland; in it the terminal gnome-terminal answers what
          is typed, and the file manager Nautilus opens. The pictures go to
          blfs/logs/screen-gdm.png and blfs/logs/screen-gnome.png, the serial log to
          blfs/logs/boot-serial-stage8.log. The tests --x, --xfce and --volman type on the text
          login of tty1: from stage 8 on GDM has the screen, so they stop it first.
Prints what the system answers. Exit code 0 means every required check passed.
"""
import atexit
import os
import re
import socket
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
VM = os.path.join(ROOT, 'vm')
RUN = os.environ.get('XDG_RUNTIME_DIR', '/tmp') + '/lfs-test'
os.makedirs(RUN, exist_ok=True)
SERIAL = RUN + '/serial.sock'
MONITOR = RUN + '/monitor.sock'
for path in (SERIAL, MONITOR):
    if os.path.exists(path):
        os.unlink(path)

GNOME = '--gnome' in sys.argv[1:]
VOLMAN = '--volman' in sys.argv[1:]
XFCE = '--xfce' in sys.argv[1:] or VOLMAN
X = '--x' in sys.argv[1:] or XFCE
FW = '--fw' in sys.argv[1:] or X or GNOME
BLFS = '--blfs' in sys.argv[1:] or FW
SSH_PORT = 2261  # the same as LFS_SSH_PORT in vm-common.sh
FW_PORT = 2262   # this laptop's port that leads to port 8000 inside, where the firewall lets nothing in
qemu = subprocess.Popen([
    'qemu-system-x86_64', '-name', 'lfs-test', '-machine', 'q35,accel=kvm',
    '-cpu', os.environ.get('VM_CPU_MODEL', 'host'),  # as in vm-common.sh
    '-smp', '4', '-m', '4G',
    '-drive', f'file={VM}/lfs.qcow2,if=virtio,format=qcow2,discard=unmap',
    '-nic', f'user,model=virtio-net-pci,hostfwd=tcp:127.0.0.1:{SSH_PORT}-:22,'
            f'hostfwd=tcp:127.0.0.1:{FW_PORT}-:8000',
    '-display', 'none',
    '-serial', f'unix:{SERIAL},server,nowait',
    '-monitor', f'unix:{MONITOR},server,nowait',
    # for the graphics test, the same mouse as in scripts/run-lfs.sh: a USB tablet
] + (['-device', 'qemu-xhci', '-device', 'usb-tablet'] if X or GNOME else []))

log_path = os.path.join(ROOT, 'blfs', 'logs', 'boot-serial-stage8.log') if GNOME else \
    os.path.join(ROOT, 'blfs', 'logs', 'boot-serial-stage6.log') if VOLMAN else \
    os.path.join(ROOT, 'blfs', 'logs', 'boot-serial-stage5.log') if XFCE else \
    os.path.join(ROOT, 'blfs', 'logs', 'boot-serial-stage3.log') if X else \
    os.path.join(ROOT, 'blfs', 'logs', 'boot-serial-stage2.log') if FW else \
    os.path.join(ROOT, 'blfs', 'logs', 'boot-serial.log') if BLFS else \
    os.path.join(ROOT, 'logs', 'lfs-boot-serial.log')
os.makedirs(os.path.dirname(log_path), exist_ok=True)
boot_log = open(log_path, 'w', encoding='utf-8', errors='replace')
sock = socket.socket(socket.AF_UNIX)
for _ in range(100):
    try:
        sock.connect(SERIAL)
        break
    except OSError:
        time.sleep(0.1)
sock.settimeout(1)
buf = ''
# Control sequences for the terminal: colours, cursor moves, and the OSC 3008 context marks
# that systemd's /etc/profile.d/80-systemd-osc-context.sh adds around every prompt and command.
# They are not text, so they are dropped before matching. A sequence cut in two by recv()
# stays in buf until its end arrives.
ESCAPES = re.compile(r'\x1b[\]P][^\x07\x1b]*(?:\x07|\x1b\\)|\x1b\[[0-?]*[ -/]*[@-~]|\x1b[()][0-9A-Za-z]|\x1b[78=>]')
# The serial port is the kernel's console too, and a kernel message can land anywhere: first in an
# answer (on GitHub on 2026-11-30, "clocksource: Watchdog remote CPU 3 read timed out" in the
# answer of "certificates"), and even in the middle of a line, between the two characters that end
# an OSC 3008 mark (2026-12-01, the prompt came as "\LFSTEST# "). Such a message starts with the
# time since boot in brackets and ends its line. It is taken out of buf first, before the control
# sequences, and run() shows the ones that came during its command apart.
KERNEL_MESSAGE = re.compile(r'\[ *\d+\.\d+\] [^\n]*\n')
kernel_messages = []


def pump():
    global buf
    try:
        data = sock.recv(65536)
    except TimeoutError:
        return
    if data:
        text = data.decode('utf-8', 'replace').replace('\r', '')
        boot_log.write(text)
        boot_log.flush()
        buf += text
        kernel_messages.extend(m.group().strip() for m in KERNEL_MESSAGE.finditer(buf))
        buf = ESCAPES.sub('', KERNEL_MESSAGE.sub('', buf))


def expect(pattern, timeout):
    global buf
    deadline = time.time() + timeout
    while time.time() < deadline:
        m = re.search(pattern, buf)
        if m:
            out = buf[:m.start()]
            buf = buf[m.end():]
            return out
        if qemu.poll() is not None:
            raise SystemExit(f'qemu exited while waiting for {pattern!r}')
        pump()
    raise SystemExit(f'timeout waiting for {pattern!r}; last output:\n{buf[-1500:]}')


def send(line):
    sock.sendall((line + '\n').encode())


def monitor(command):
    m = socket.socket(socket.AF_UNIX)
    m.connect(MONITOR)
    m.settimeout(2)
    m.sendall((command + '\n').encode())
    time.sleep(1)
    m.close()


# QEMU's names of the keys of a US keyboard, the layout of the LFS console. Letters and digits
# are named by themselves.
KEY_NAMES = {' ': 'spc', '\n': 'ret', '-': 'minus', '=': 'equal', '.': 'dot', ',': 'comma', '/': 'slash',
             ';': 'semicolon', "'": 'apostrophe', '`': 'grave_accent', '\\': 'backslash',
             '[': 'bracket_left', ']': 'bracket_right'}
# Characters typed with Shift, and the key under each
SHIFTED = dict(zip('~!@#$%^&*()_+{}|:"<>?', '`1234567890-=[]\\;\',./'))


def key_name(ch):
    if ch in SHIFTED:
        return 'shift-' + key_name(SHIFTED[ch])
    if ch.isupper():
        return 'shift-' + ch.lower()
    return KEY_NAMES.get(ch, ch)


def type_on_screen(text):
    """Types text on the keyboard of the machine, as a person at its screen would."""
    m = socket.socket(socket.AF_UNIX)
    m.connect(MONITOR)
    for ch in text:
        m.sendall(f'sendkey {key_name(ch)}\n'.encode())
        time.sleep(0.15)
    time.sleep(0.5)
    m.close()


def stop_vm_if_left():
    """If the test stops early, do not leave the machine running: press its power button,
    and pull the plug only if it is still on after a minute."""
    if qemu.poll() is not None:
        return
    print('test stopped early: powering the machine off')
    try:
        monitor('system_powerdown')
        qemu.wait(timeout=60)
    except (OSError, subprocess.TimeoutExpired):
        qemu.kill()


atexit.register(stop_vm_if_left)

PROMPT = 'LFSTEST# '
start = time.time()
expect(r'login: ', 180)
print(f'login prompt on the serial port after {time.time() - start:.0f}s')
monitor(f'screendump {RUN}/screen.png -f png')
send('root')
expect(r'Password: ', 30)
send('lfs')
time.sleep(2)
# unset HISTFILE: the test must not leave its commands in root's shell history
send(f"unset HISTFILE; export PS1='{PROMPT}' TERM=dumb PAGER=cat SYSTEMD_PAGER=cat")
# The prompt must start a line: the echo of the command above also contains "LFSTEST# ",
# and a read can end right after it.
expect('\n' + re.escape(PROMPT) + r'\s*$', 30)


def run(command, timeout=60):
    global buf
    buf = ''
    kernel_messages.clear()
    send(command)
    out = expect('\n' + re.escape(PROMPT), timeout)
    # drop the echoed command
    out = out.split('\n', 1)[1] if '\n' in out else ''
    # The kernel's messages are not in the answer (pump): they are shown apart.
    for line in kernel_messages:
        print(f'      kernel message: {line}')
    kernel_messages.clear()
    return out


CHECKS = [
    ('kernel', 'uname -srm', r'Linux 7\.1\.8-?\S* x86_64'),
    ('system', 'grep PRETTY /etc/os-release', r'Linux From Scratch 13\.1-systemd'),
    ('systemd state', 'systemctl is-system-running --wait', r'running|degraded'),
    ('failed units', 'systemctl --failed --no-legend --plain', None),
    ('root filesystem', 'findmnt -no SOURCE,FSTYPE,OPTIONS /', r'/dev/vda2 ext4 rw'),
    ('address', 'ip -br -4 addr show scope global', r'en\S+\s+UP\s+10\.0\.2\.15'),
    ('gateway ping', 'ping -c1 -W3 10.0.2.2 | tail -2', r'1 (packets )?received'),
    ('DNS', 'resolvectl query --legend=no www.linuxfromscratch.org 2>&1 | head -3', r'\d+\.\d+\.\d+\.\d+|:'),
    ('time zone', 'readlink /etc/localtime', r'/usr/share/zoneinfo/\S+'),  # TIMEZONE in gen_build.py
    ('compiler', "echo 'int main(void){puts(\"hello from LFS\");}' > /tmp/h.c && "
                 "gcc -include stdio.h /tmp/h.c -o /tmp/h && /tmp/h && gcc --version | head -1",
     r'hello from LFS\nGCC|hello from LFS\ngcc'),
    ('python and openssl', "python3 -c 'import ssl,sys; print(sys.version.split()[0], ssl.OPENSSL_VERSION)'",
     r'3\.14\.7 OpenSSL'),
    ('editor', 'vim --version | head -1', r'VIM'),
    ('man page', 'man -w ls', r'/usr/share/man'),
    ('disk', 'df -h / | tail -1', None),
    ('memory', 'free -h | head -2', None),
    ('errors this boot', 'journalctl -b -p err --no-pager -q | cut -c1-150 | head -20', None),
]
# What BLFS stage 1 added.
BLFS_CHECKS = [
    ('certificates', 'trust list --filter=ca-anchors | grep -c "^pkcs11:"; ls /etc/ssl/certs | wc -l', r'^\d{3}\n\d+'),
    ('https with curl', 'curl -sS -o /dev/null -w "%{http_code} verify=%{ssl_verify_result}\\n" '
                        'https://www.linuxfromscratch.org/', r'^200 verify=0'),
    ('https with wget', 'wget -q -O /dev/null https://www.linuxfromscratch.org/ && echo downloaded', r'downloaded'),
    # 60: the server's certificate could not be verified. Up to 3 tries: once the site reset the
    # connection (29.11, error 35) and answered properly a minute later.
    ('bad certificate refused', 'for i in 1 2 3; do r=$(curl -sS -o /dev/null https://self-signed.badssl.com/ 2>&1 '
                                '| head -1); case "$r" in *"(60)"*) break ;; esac; sleep 2; done; echo "$r"',
     r'curl: \(60\) SSL certificate'),
    ('certificate update timer', 'systemctl is-enabled update-pki.timer', r'^enabled'),
    ('ssh server', 'systemctl is-active sshd', r'^active'),
    ('sudo', 'sudo -V | head -1', r'Sudo version 1\.9\.17p2'),
    ('user', 'id lfs', r'groups=.*wheel'),
    ('startup scripts', 'ls /etc/profile.d', r'i18n\.sh'),
    ('systemd terminal marks', 'grep -n -E "TERM|return" /etc/profile.d/80-systemd-osc-context.sh | head -8', None),
]
# What BLFS stage 2 added: the firewall. The last check leaves a test web server running inside,
# for the check from this laptop below.
FW_CHECKS = [
    ('firewall service', 'systemctl is-active iptables', r'^active'),
    # "; echo": the prompt must start a line
    ('firewall tables in the kernel', 'sort /proc/net/ip_tables_names | tr "\\n" " "; echo', r'filter.*nat'),
    ('firewall rules', 'iptables -S INPUT',
     r'(?s)-P INPUT DROP.*-A INPUT -i lo -j ACCEPT.*ESTABLISHED.*--dport 22 -j ACCEPT.*FIREWALL:INPUT'),
    ('test server answers inside', 'python3 -m http.server 8000 --directory /tmp >/dev/null 2>&1 & sleep 1; '
                                   'curl -s -o /dev/null -w "%{http_code}\\n" http://127.0.0.1:8000/', r'(?m)^200$'),
]
# After the laptop has tried to reach the test server.
FW_AFTER = [
    # the last such line of the kernel log, without the long MAC= field; the address the
    # pattern asks for is in the log line only, not in the echo of the command
    ('the firewall logged it', 'journalctl -k -q --no-pager | grep "FIREWALL:INPUT .*DPT=8000" | tail -1 | '
                               "sed 's/ MAC=[^ ]*//' | cut -c1-220",
     r'FIREWALL:INPUT .*SRC=10\.0\.2\.2 .*DPT=8000'),
    ('test server stopped', 'kill %1; wait; echo stopped', r'stopped'),
]


def check(name, command, want):
    result = run(command).strip()
    ok = want is None or re.search(want, result) is not None
    print(f'[{"OK " if ok else "BAD"}] {name}: {result}')
    if not ok:
        failed.append(name)


def free_tty1():
    """From stage 8 on GDM has the screen, and the older tests type on the text login of tty1. GDM's
    unit "Conflicts=getty@tty1.service": that login does not come back by itself when GDM stops."""
    if run('systemctl is-active gdm; true').strip() == 'active':
        print('GDM has the screen: it is stopped for this test, the text login of tty1 started instead')
        run('systemctl stop gdm && systemctl start getty@tty1 && chvt 1; sleep 3; true', 120)


failed = []
for name, command, want in CHECKS + (BLFS_CHECKS if BLFS else []) + (FW_CHECKS if FW else []):
    check(name, command, want)


def host_ssh(user, command, extra=()):
    """Runs a command in LFS over SSH from this laptop, with the key of user lfs."""
    r = subprocess.run(['ssh', '-F', '/dev/null', '-i', f'{VM}/ssh/lfs_ed25519', '-p', str(SSH_PORT),
                        '-o', 'StrictHostKeyChecking=no', '-o', 'UserKnownHostsFile=/dev/null',
                        '-o', 'LogLevel=ERROR', '-o', 'ConnectTimeout=10', '-o', 'BatchMode=yes',
                        '-o', 'IdentitiesOnly=yes', '-o', 'IdentityAgent=none', *extra,
                        f'{user}@127.0.0.1', command], capture_output=True, text=True, timeout=60)
    return r.returncode, (r.stdout + r.stderr).strip()


# name, user, command, extra ssh options, should it succeed, what the answer must contain
SSH_CHECKS = [
    ('ssh login with the key', 'lfs', 'id -un; id -Gn', (), True, r'(?ms)^lfs$.*\bwheel\b'),
    ('sudo over ssh', 'lfs', "echo lfs | sudo -S -p '' id -u", (), True, r'(?m)^0$'),
    ('root may not log in over ssh', 'root', 'true', (), False, r'Permission denied'),
    ('no password logins', 'lfs', 'true',
     ('-o', 'PubkeyAuthentication=no', '-o', 'PreferredAuthentications=password,keyboard-interactive'),
     False, r'Permission denied \(publickey\)'),
]
if BLFS:
    for name, user, command, extra, should, want in SSH_CHECKS:
        rc, result = host_ssh(user, command, extra)
        ok = (rc == 0) == should and re.search(want, result) is not None
        print(f'[{"OK " if ok else "BAD"}] {name}: exit {rc}: {result}')
        if not ok:
            failed.append(name)



def host_http(port, timeout=5):
    """Asks for a web page through a forwarded port of the VM; returns what came back."""
    try:
        with socket.create_connection(('127.0.0.1', port), timeout=timeout) as s:
            s.sendall(b'GET / HTTP/1.0\r\n\r\n')
            return s.recv(200).decode('latin-1') or 'the connection was closed, nothing came back'
    except OSError as e:  # a timeout is an OSError too
        return f'no answer in {timeout}s ({e.__class__.__name__})'


if FW:
    answer = host_http(FW_PORT)
    ok = not answer.startswith('HTTP/')
    print(f'[{"OK " if ok else "BAD"}] closed to this laptop (port 8000 inside): {answer.splitlines()[0]}')
    if not ok:
        failed.append('closed to this laptop')
    for name, command, want in FW_AFTER:
        check(name, command, want)

# BLFS stage 3: the book's "Testing Xorg". "To test the Xorg installation, issue startx. This
# command brings up a rudimentary window manager called twm with three xterm windows and one
# xclock window." A normal user does it, on the screen: so Xorg runs without root rights, with
# the help of systemd-logind.
X_ENV = 'DISPLAY=:0 XAUTHORITY=/home/lfs/.Xauthority'
X_CHECKS = [
    # all cards: the first one can be vgem, the virtual card for llvmpipe (its driver: faux_driver)
    ('video driver of the kernel', 'for d in /sys/class/drm/card*/device/driver; do basename $(readlink $d); done',
     r'bochs'),
    ('logins through PAM tell logind', 'grep pam_systemd /etc/pam.d/system-session', r'pam_systemd\.so'),
    ('polkit', 'pkaction --version', r'pkaction version 127'),
]
X_RUNNING = [
    ('session of user lfs on the screen', 'loginctl list-sessions --no-legend', r'lfs\s+seat0\s.*\btty1\b'),
    # startx runs /usr/bin/X, a link to Xorg: then the process is called X
    ('Xorg runs as user lfs, not root', 'ps -o user=,comm= -C X,Xorg', r'(?m)^lfs\s+(X|Xorg)$'),
    ('window manager', 'pgrep -u lfs -l -x twm', r'\d+ twm'),
    ('mouse: the USB tablet', 'grep -o "input driver .libinput. for .QEMU QEMU USB Tablet." '
                              '/home/lfs/.local/share/xorg/Xorg.0.log', r"input driver 'libinput' for 'QEMU QEMU USB Tablet'"),
    # the program of each window, from its class: ("xclock" "XClock"); the xterm of the login
    # shell is started with -name login
    ('windows', f"{X_ENV} xwininfo -root -tree | sed -nE 's/.*\\(\"(xclock|xterm|login)\" .*/\\1/p' | sort | uniq -c",
     r'(?s)\d+ login.*\d+ xclock.*\d+ xterm'),
    ('OpenGL', f'{X_ENV} glxinfo -B | grep -E "direct rendering|OpenGL renderer"',
     r'direct rendering: Yes(?s:.)*llvmpipe'),
    ('errors in the log of Xorg', "grep -F '(EE)' /home/lfs/.local/share/xorg/Xorg.0.log | head -8", None),
]
# BLFS stage 4, git and Rust. cURL was built again before Rust, with nghttp2: its page says
# that is "required to use the system cURL in Rustc".
GIT_CHECKS = [
    ('git', 'git --version', r'git version 2\.55\.0'),
    ('Rust', '/opt/rustc/bin/rustc --version', r'rustc 1\.97\.1'),
    ('cURL with HTTP/2', 'curl -V | grep -o -w HTTP2', r'HTTP2'),
    ('cargo uses the system cURL', 'ldd /opt/rustc/bin/cargo | grep -o "libcurl[^ ]*"', r'libcurl'),
]
# BLFS stage 5, Xfce. The page xfce4-session, "Starting Xfce4": "To start Xfce4 using
# xinit-1.4.4, run the following commands". User lfs types them on the screen.
XFCE_START = '''cat > ~/.xinitrc << "EOF"
dbus-launch --exit-with-x11 startxfce4
EOF

startx
'''
XFCE_CHECKS = [
    # gdk-pixbuf was built twice: the second time with glycin, which loads the images
    ('gdk-pixbuf loads images through glycin', 'ldd /usr/lib/libgdk_pixbuf-2.0.so.0 | grep -o "libglycin[^ ]*"',
     r'libglycin'),
]
# Runs the rest as user lfs on the desktop, with the session bus that dbus-launch started for it
# (from the environment of xfce4-session). sudo: LFS builds util-linux without runuser.
XFCE_BUS = (r"b=$(tr '\0' '\n' < /proc/$(pgrep -u lfs -x xfce4-session)/environ | grep ^DBUS_SESSION_BUS_ADDRESS=); "
            r'sudo -u lfs env DISPLAY=:0 XAUTHORITY=/home/lfs/.Xauthority "$b"')
XFCE_RUNNING = [
    ('session of user lfs on the screen', 'loginctl list-sessions --no-legend', r'lfs\s+seat0\s.*\btty1\b'),
    ('Xorg runs as user lfs, not root', 'ps -o user=,comm= -C X,Xorg', r'(?m)^lfs\s+(X|Xorg)$'),
    # it asks for the screen before it answers
    ('Xfce', f'{X_ENV} xfce4-session --version | head -1', r'xfce4-session 4\.20\.4'),
    # session, window manager, panel, desktop, settings
    ('programs of Xfce', 'for p in xfce4-session xfwm4 xfce4-panel xfdesktop xfsettingsd; do '
                         'pgrep -u lfs -x $p >/dev/null && echo "$p: runs" || echo "$p: NOT RUNNING"; done',
     r'(?s)\A(?!.*NOT RUNNING).*xfsettingsd: runs'),
    # names longer than 15 letters: pgrep sees them in the whole command line only (-f)
    ('power manager', 'pgrep -u lfs -f xfce4-power-manager >/dev/null && echo runs', r'runs'),
    ('polkit agent', 'pgrep -u lfs -f polkit-gnome-authentication-agent-1 >/dev/null && echo runs', r'runs'),
    ('the panel and the desktop on the screen',
     f"{X_ENV} xwininfo -root -tree | sed -nE 's/.*\\(\"(xfce4-panel|xfdesktop)\" .*/\\1/p' | sort | uniq -c",
     r'(?s)\d+ xfce4-panel.*\d+ xfdesktop'),
    # The page xfce4-notifyd: "You can test the notification daemon with the command notify-send,
    # to be run in a graphical environment".
    ('notification', XFCE_BUS + """ sh -c 'notify-send -i info Information "Hi ${USER}, This is a Test"' && """
                     'sleep 3 && pgrep -u lfs -x xfce4-notifyd >/dev/null && echo shown', r'shown'),
    ('errors in the log of Xorg', "grep -F '(EE)' /home/lfs/.local/share/xorg/Xorg.0.log | head -8", None),
]
# BLFS stage 6, thunar-volman and what it needs.
VOLMAN_CHECKS = [
    # the kernel of stage 6: the options asked for are built in (scripts/config --enable)
    ('FUSE in the kernel (page Fuse)', 'grep -w fuse /proc/filesystems', r'\bfuse\b'),
    ('device mapper targets (pages LVM2, cryptsetup)', 'dmsetup targets | cut -d" " -f1 | sort | tr "\\n" " "; echo',
     r'(?=.*\bcrypt\b)(?=.*\bsnapshot\b)(?=.*\bthin-pool\b)(?=.*\bcache\b)'),
    ('UDMABUF (page GTK 4)', 'ls /dev/udmabuf', r'/dev/udmabuf'),
    ('GnuPG', 'gpg --version | head -1', r'gpg \(GnuPG\) 2\.5\.21'),
    ('GTK 4', 'pkg-config --modversion gtk4', r'4\.22\.4'),
    # Mesa again, after Vulkan-Loader: the driver swrast is called lavapipe (lvp)
    ('Vulkan driver of Mesa', 'ls /usr/share/vulkan/icd.d', r'lvp_icd'),
    ('PipeWire', 'pipewire --version | tail -1', r'1\.6\.8'),
    # the page Wireplumber: "enable the systemd user units"
    ('sound starts with a session', 'systemctl --global is-enabled pipewire.socket pipewire-pulse.socket '
                                    'wireplumber.service | tr "\\n" " "; echo', r'(?m)^enabled enabled enabled'),
    ('UDisks sees the disk', 'udisksctl status', r'\bvda\b'),
]
# The stick: a small file system with one file, made here. Plugged in and out through QEMU's monitor.
STICK = RUN + '/stick.img'
STICK_PLUG = [f'drive_add 0 if=none,id=stick,format=raw,file={STICK}',
              'device_add usb-storage,id=stick,drive=stick,removable=on']
VOLMAN_RUNNING = [
    # it needs a display even to say its version
    ('thunar-volman', f'{X_ENV} thunar-volman --version | head -1', r'thunar-volman 4\.20\.0'),
    # Thunar, started by the session, runs thunar-volman for each new device ("misc-volume-management",
    # on by default)
    ('Thunar watches for new devices', "pgrep -u lfs -fi 'thunar --daemon' >/dev/null && echo runs", r'runs'),
    ('volume monitor of Gvfs', 'pgrep -u lfs -f gvfs-udisks2-volume-monitor >/dev/null && echo runs', r'runs'),
    # the user's own systemd, which starts PipeWire, listens in XDG_RUNTIME_DIR
    ('sound server of the session', 'sudo -u lfs env XDG_RUNTIME_DIR=/run/user/$(id -u lfs) systemctl --user '
                                    'is-active pipewire.socket pipewire-pulse.socket | tr "\\n" " "; echo',
     r'(?m)^active active'),
    # setsid: the program must stay when the command that started it ends. A message of the kernel may
    # come first on the console: the count is looked for as a line of its own.
    ('a GTK 4 program on the screen', XFCE_BUS + " sh -c 'setsid -f gtk4-demo >/dev/null 2>&1; sleep 10; "
                                      "xwininfo -root -tree | grep -c -E \"gtk4-demo|GTK Demo\"'",
     r'(?m)^[1-9]\d*$'),
    # what thunar-volman-settings sets: "Mount removable drives when hot-plugged" and "Browse removable
    # media when inserted"; both are off until the user switches them on
    ('switched on: mount drives when plugged in, and open them',
     XFCE_BUS + " sh -c 'xfconf-query -c thunar-volman -p /automount-drives/enabled -n -t bool -s true && "
                "xfconf-query -c thunar-volman -p /autobrowse/enabled -n -t bool -s true && "
                "xfconf-query -c thunar-volman -l -v'",
     r'(?s)(?=.*/automount-drives/enabled\s+true)(?=.*/autobrowse/enabled\s+true)'),
]
VOLMAN_PLUGGED = [
    # thunar-volman waits 5 seconds before it mounts; UDisks mounts into /run/media/<user>/<label>
    ('the stick is mounted by thunar-volman',
     'for i in $(seq 45); do m=$(findmnt -n -o TARGET -S LABEL=LFSTEST) && break; sleep 1; done; '
     'echo "$m"; cat "$m/hello.txt"', r'/run/media/lfs/LFSTEST\n(?:\[[^\n]*\n)*hello from the USB stick'),
    ('Gvfs lists it', XFCE_BUS + ' gio mount -l | grep -o "LFSTEST.*" | head -2', r'LFSTEST'),
    ('opened in Thunar', f'sleep 3; {X_ENV} xwininfo -root -tree | grep -c LFSTEST', r'(?m)^[1-9]\d*$'),
]
VOLMAN_AFTER = [
    ('the user unmounts it', XFCE_BUS + ' gio mount -u "$(findmnt -n -o TARGET -S LABEL=LFSTEST)"; sleep 2; '
                             'findmnt -S LABEL=LFSTEST || echo unmounted', r'unmounted'),
]
# BLFS stages 7 and 8, GNOME. Before the login: the network, the kernel and the services of stage 7.
GNOME_CHECKS = [
    # NetworkManager took the network over from systemd-networkd at the boot after stage 7
    ('NetworkManager has the network', 'nmcli -t -f TYPE,STATE,DEVICE device | grep ^ethernet',
     r'(?m)^ethernet:connected:en\S+'),
    ('waiting for the network at boot', 'systemctl is-enabled NetworkManager-wait-online '
                                        'systemd-networkd-wait-online | tr "\\n" " "; echo', r'(?m)^enabled disabled'),
    # the kernel of stage 7
    # The kernel says so when it starts. The file /sys/kernel/security/lsm is not there: no page asks
    # for the file system securityfs (SECURITYFS).
    ('Landlock in the kernel (page Localsearch)', 'journalctl -k -b --no-pager | grep -o "landlock: Up and running"',
     r'landlock: Up and running'),
    ('mouse in the text console (page GPM)', 'systemctl is-active gpm', r'^active'),
    ('power profiles (page power-profiles-daemon)', 'powerprofilesctl get', r'(?m)^(balanced|performance|power-saver)$'),
    ('printing (page Cups)', 'lpstat -r', r'scheduler is running'),
    ('GNOME Shell', 'gnome-shell --version', r'GNOME Shell 50\.4'),
    ('GDM', 'systemctl is-active gdm', r'^active'),
]
# GDM 50 shows its login screen as a user it makes when needed: gdm-greeter, gdm-greeter-2 and so on.
GREETER_UP = 'ps -eo user:40=,comm= | grep -Eq "^gdm-greeter(-[0-9]+)? +gnome-shell$" && echo yes; true'
GREETER = ('the login screen of GDM', 'loginctl list-sessions --no-legend', r'gdm-greeter\S*\s+seat0')
LFS_SHELL_UP = 'pgrep -u lfs -x gnome-shell >/dev/null && echo yes; true'
# Runs a command as user lfs in the session GDM started: with its bus and its Wayland display.
GNOME_ENV = ('sudo -u lfs env XDG_RUNTIME_DIR=/run/user/$(id -u lfs) WAYLAND_DISPLAY=wayland-0 '
             'DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$(id -u lfs)/bus')
OVERVIEW = (GNOME_ENV + ' gdbus call --session --dest org.gnome.Shell --object-path /org/gnome/Shell '
            '--method org.freedesktop.DBus.Properties.Get org.gnome.Shell OverviewActive; true')
GNOME_RUNNING = [
    ('session of user lfs on Wayland', "for s in $(loginctl list-sessions --no-legend | awk '{print $1}'); do "
                                       "loginctl show-session $s -p Name -p Type | sort | tr '\\n' ' '; echo; done",
     r'(?m)^Name=lfs Type=wayland'),
    # The desktop is seen in the environment of the shell itself. logind's field Desktop stays empty:
    # GDM 50 sets XDG_SESSION_DESKTOP when it starts the session's program (gdm-session.c,
    # set_up_session_environment), after the PAM session, and with it logind's record, is open.
    ('GNOME in that session', "tr '\\0' '\\n' < /proc/$(pgrep -u lfs -x gnome-shell | head -1)/environ | "
                              "grep -E '^XDG_(CURRENT_DESKTOP|SESSION_DESKTOP|SESSION_TYPE)=' | sort",
     r'(?s)XDG_CURRENT_DESKTOP=GNOME\n.*XDG_SESSION_TYPE=wayland'),
    # A process name is cut to 15 characters, so gnome-session is looked for in the whole command line.
    ('programs of GNOME', 'for p in gnome-shell gsd-power gsd-media-keys; do pgrep -u lfs -x $p >/dev/null && '
                          'echo "$p: runs" || echo "$p: NOT RUNNING"; done; pgrep -u lfs -f gnome-session >/dev/null '
                          '&& echo "gnome-session: runs" || echo "gnome-session: NOT RUNNING"',
     r'(?s)\A(?!.*NOT RUNNING).*gnome-session: runs'),
]
# Typed on the screen: in the search of the overview, then in the terminal window. The word "terminal"
# alone finds the terminals of Xfce, VTE and XTerm too; "gnome" is only in GNOME's, in its command
# gnome-terminal.
TERMINAL_SEARCH = 'gnome terminal'
TERMINAL_TYPED = 'echo $((6*7)) > /tmp/typed-in-gnome-terminal\n'
GNOME_TERMINAL = [
    ('the terminal opens', 'for i in $(seq 20); do pgrep -u lfs -f gnome-terminal-server >/dev/null && break; sleep 2; '
                           'done; sleep 5; pgrep -u lfs -f gnome-terminal-server >/dev/null && echo runs', r'runs'),
]
GNOME_TYPED = [
    ('the terminal answers what is typed', 'sleep 2; cat /tmp/typed-in-gnome-terminal', r'(?m)^42$'),
    ('Nautilus opens', GNOME_ENV + " sh -c 'setsid -f nautilus --new-window >/dev/null 2>&1; sleep 10; "
                                   "pgrep -u lfs -x nautilus >/dev/null && echo runs'", r'runs'),
]
GNOME_LOGOUT = ('GNOME stops when the user logs out',
                GNOME_ENV + ' gnome-session-quit --logout --no-prompt; for i in $(seq 40); do pgrep -u lfs -x '
                            'gnome-shell >/dev/null || break; sleep 1; done; pgrep -u lfs -x gnome-shell || echo stopped',
                r'stopped')


def wait_until(command, seconds):
    """Runs the command every 3 seconds until it says "yes", but not longer than the seconds given."""
    deadline = time.time() + seconds
    while time.time() < deadline:
        if run(command).strip().endswith('yes'):
            return
        time.sleep(3)
    print(f'      waited {seconds}s, in vain: {command}')


if VOLMAN:
    content = RUN + '/stick'
    subprocess.run(['rm', '-rf', content, STICK], check=True)
    os.makedirs(content)
    with open(content + '/hello.txt', 'w') as f:
        f.write('hello from the USB stick\n')
    subprocess.run(['mke2fs', '-q', '-t', 'ext4', '-L', 'LFSTEST', '-d', content, STICK, '16M'], check=True)
if XFCE:
    for name, command, want in X_CHECKS + GIT_CHECKS + XFCE_CHECKS + (VOLMAN_CHECKS if VOLMAN else []):
        check(name, command, want)
    free_tty1()
    type_on_screen('lfs\n')
    time.sleep(2)
    type_on_screen('lfs\n')
    time.sleep(4)
    type_on_screen(XFCE_START)
    deadline = time.time() + 180
    while time.time() < deadline and 'up' not in run(
            'pgrep -u lfs -x xfdesktop >/dev/null && pgrep -u lfs -x xfce4-panel >/dev/null && echo up; true'):
        time.sleep(3)
    time.sleep(10)  # let the panel and the desktop draw themselves
    for name, command, want in XFCE_RUNNING:
        check(name, command, want)
    picture = os.path.join(ROOT, 'blfs', 'logs', 'screen-xfce.png')
    if VOLMAN:
        for name, command, want in VOLMAN_RUNNING:
            check(name, command, want)
        for command in STICK_PLUG:
            monitor(command)
        for name, command, want in VOLMAN_PLUGGED:
            check(name, command, want)
        picture = os.path.join(ROOT, 'blfs', 'logs', 'screen-volman.png')
    monitor(f'screendump {picture} -f png')
    print('the screen with Xfce:', picture)
    if VOLMAN:
        for name, command, want in VOLMAN_AFTER:
            check(name, command, want)
        monitor('device_del stick')
        run('pkill -u lfs -x gtk4-demo; true')
    check('Xfce stops when the user logs out',
          XFCE_BUS + " xfce4-session-logout --logout --fast; for i in $(seq 30); do pgrep -x 'X|Xorg' >/dev/null "
          "|| break; sleep 1; done; pgrep -x 'X|Xorg' || echo stopped", r'stopped')
elif X:
    for name, command, want in X_CHECKS:
        check(name, command, want)
    free_tty1()
    type_on_screen('lfs\n')
    time.sleep(2)
    type_on_screen('lfs\n')
    time.sleep(4)
    type_on_screen('startx\n')
    deadline = time.time() + 90
    while time.time() < deadline and 'up' not in run('pgrep -u lfs -x xclock >/dev/null && echo up; true'):
        time.sleep(3)
    time.sleep(5)  # let the windows draw themselves
    for name, command, want in X_RUNNING:
        check(name, command, want)
    picture = os.path.join(ROOT, 'blfs', 'logs', 'screen-x.png')
    monitor(f'screendump {picture} -f png')
    print('the screen with X:', picture)
    # "running exit from this terminal will exit the X Window session"
    check('X stops', "pkill -u lfs -f 'xterm.*-name login'; sleep 3; pgrep -x 'X|Xorg' || echo stopped", r'stopped')
elif GNOME:
    for name, command, want in GNOME_CHECKS:
        check(name, command, want)
    wait_until(GREETER_UP, 180)
    check(*GREETER)
    time.sleep(10)  # let the login screen draw itself
    picture = os.path.join(ROOT, 'blfs', 'logs', 'screen-gdm.png')
    monitor(f'screendump {picture} -f png')
    print('the login screen of GDM:', picture)
    # The login screen lists the users, and the first one has the keyboard: Enter chooses it, then
    # its password.
    type_on_screen('\n')
    time.sleep(3)
    type_on_screen('lfs\n')
    wait_until(LFS_SHELL_UP, 180)
    time.sleep(15)  # let GNOME start its programs
    for name, command, want in GNOME_RUNNING:
        check(name, command, want)
    # GNOME starts with the overview of windows and programs open, and what is typed there goes to
    # its search. If it is closed, the Super key opens it, as a person would.
    overview = run(OVERVIEW).strip()
    print(f'      the overview is open: {overview}')
    if 'true' not in overview:
        monitor('sendkey meta_l')
        time.sleep(3)
    type_on_screen(TERMINAL_SEARCH)
    time.sleep(3)
    type_on_screen('\n')
    for name, command, want in GNOME_TERMINAL:
        check(name, command, want)
    run('rm -f /tmp/typed-in-gnome-terminal')
    type_on_screen(TERMINAL_TYPED)
    for name, command, want in GNOME_TYPED:
        check(name, command, want)
    picture = os.path.join(ROOT, 'blfs', 'logs', 'screen-gnome.png')
    monitor(f'screendump {picture} -f png')
    print('the screen with GNOME:', picture)
    check(*GNOME_LOGOUT)
    wait_until(GREETER_UP, 120)
    check('the login screen comes back', *GREETER[1:])

monitor(f'screendump {RUN}/screen-after-login.png -f png')
print('screens:', f'{RUN}/screen.png', f'{RUN}/screen-after-login.png')
# If the shutdown hangs (README, «Сбои»: it happens now and then), the keys Alt+SysRq+W make the
# kernel list what waits. systemd lets only one SysRq function through; the test allows all of
# them, until the machine is off.
run('echo 1 > /proc/sys/kernel/sysrq')
send('poweroff')
# Keep reading the serial port while the system shuts down. If nobody reads it, the port's
# buffer fills up and the kernel waits on every character it prints there.
start = time.time()
while qemu.poll() is None and time.time() - start < 90:
    pump()
warnings = []
if qemu.poll() is not None:
    print(f'clean power-off: yes, after {time.time() - start:.0f}s')
else:
    # A known rare problem, not a failed check: the machine stops in the middle of shutting down.
    # Keep what can be seen, next to the serial log: systemd shows what it waits for ("A stop job
    # is running for ...") on the screen, not on the serial port.
    shot = os.path.join(os.path.dirname(log_path), 'screen-power-off.png')
    monitor(f'screendump {shot} -f png')

    def sysrq(key, seconds):
        monitor(f'sendkey alt-sysrq-{key}')
        t = time.time()
        while qemu.poll() is None and time.time() - t < seconds:
            pump()

    # Alt+SysRq+W: the kernel lists the tasks that wait (on the serial port, into the log)
    sysrq('w', 10)
    monitor(f'screendump {shot[:-4]}-sysrq.png -f png')
    # Then the careful way out: S writes everything to the disk, U remounts it read-only, O
    # powers the machine off.
    for key in 's', 'u', 'o':
        if qemu.poll() is None:
            sysrq(key, 5)
    warnings.append('power-off hung')
    print(f'clean power-off: NO, the machine hung (a known rare problem, README «Сбои»); screens: '
          f'{shot}, {shot[:-4]}-sysrq.png')
boot_log.close()
if warnings:
    print('WARNING: ' + ', '.join(warnings))
print('FAILED: ' + ', '.join(failed) if failed else 'ALL REQUIRED CHECKS PASSED')
sys.exit(1 if failed else 0)
