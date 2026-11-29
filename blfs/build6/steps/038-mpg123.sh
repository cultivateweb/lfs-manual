# BLFS 13.1-systemd, Chapter 43. Audio Utilities: mpg123-1.33.7 (page "mpg123")
# main: https://downloads.sourceforge.net/mpg123/mpg123-1.33.7.tar.bz2  md5 46ceab9bfb0f04e739f010b88de5943d
# Recommended: alsa-lib-1.2.16.1
# Optional: PulseAudio-17.0 , sdl2-compat-2.32.70 , JACK , OpenAL and PortAudio
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
