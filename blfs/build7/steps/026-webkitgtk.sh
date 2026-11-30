# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: WebKitGTK-2.52.5 (page "webkitgtk")
# main: https://webkitgtk.org/releases/webkitgtk-2.52.5.tar.xz  md5 84bddd5381f3a518c7caac66ad98646e
# Required: Cairo-1.18.4 , CMake-4.4.2 , gst-plugins-base-1.28.6 , gst-plugins-bad-1.28.6 , GTK-3.24.52 , GTK-4.22.4 , ICU-78.3 , Little CMS-2.19.1 , libgudev-238 , libsecret-0.21.7 , libsoup-3.6.6 , libtasn1-4.21.0 , libwebp-1.6.0 , Mesa-26.1.7 , OpenJPEG-2.5.4 , Ruby-4.0.6 , unifdef-2.12 , and Which
# Recommended: bubblewrap-0.11.2 , enchant-2.8.19 , GeoClue-2.8.2 (runtime), GLib-2.88.3 (with GObject Introspection), hicolor-icon-theme-0.18 , libavif-1.4.2 , libjxl-0.12.0 , libseccomp-2.6.1 , and xdg-dbus-proxy-0.1.8
# Optional: Gi-DocGen-2026.1 , harfBuzz-14.3.1 , Wayland-1.26.0 , WOFF2-1.0.2 (deprecated), ccache , flite , Hyphen , libbacktrace , libmanette , libspiel , and sysprof
# --- block 0 (changed: -j <N> for ninja, "the quotient of the amount of available RAM and 4 GiB": "some source files of this package require more than 4 GiB of RAM to be built") ---
mkdir -vp build &&
cd        build &&

cmake -D CMAKE_BUILD_TYPE=Release     \
      -D CMAKE_INSTALL_PREFIX=/usr    \
      -D CMAKE_SKIP_INSTALL_RPATH=ON  \
      -D PORT=GTK                     \
      -D LIB_INSTALL_DIR=/usr/lib     \
      -D USE_LIBBACKTRACE=OFF         \
      -D USE_LIBHYPHEN=OFF            \
      -D ENABLE_GAMEPAD=OFF           \
      -D ENABLE_MINIBROWSER=ON        \
      -D ENABLE_DOCUMENTATION=OFF     \
      -D ENABLE_WEBDRIVER=OFF         \
      -D USE_WOFF2=OFF                \
      -D USE_GTK4=OFF                 \
      -D ENABLE_BUBBLEWRAP_SANDBOX=ON \
      -D USE_SYSPROF_CAPTURE=NO       \
      -D ENABLE_SPEECH_SYNTHESIS=OFF  \
      -W no-author -G Ninja ..        &&
ninja -j$(awk '/^MemTotal:/ { n = int($2 / (4 * 1024 * 1024)); print (n < 1 ? 1 : n) }' /proc/meminfo)
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 (changed: -j <N> for ninja, "the quotient of the amount of available RAM and 4 GiB": "some source files of this package require more than 4 GiB of RAM to be built") ---
rm -rf * .[^.]* &&

cmake -D CMAKE_BUILD_TYPE=Release         \
      -D CMAKE_INSTALL_PREFIX=/usr        \
      -D CMAKE_SKIP_INSTALL_RPATH=ON      \
      -D PORT=GTK                         \
      -D LIB_INSTALL_DIR=/usr/lib         \
      -D USE_LIBBACKTRACE=OFF             \
      -D USE_LIBHYPHEN=OFF                \
      -D ENABLE_GAMEPAD=OFF               \
      -D ENABLE_MINIBROWSER=ON            \
      -D ENABLE_DOCUMENTATION=OFF         \
      -D USE_WOFF2=OFF                    \
      -D USE_GTK4=ON                      \
      -D ENABLE_BUBBLEWRAP_SANDBOX=ON     \
      -D USE_SYSPROF_CAPTURE=NO           \
      -D ENABLE_SPEECH_SYNTHESIS=OFF      \
      -W no-author -G Ninja ..            &&
ninja -j$(awk '/^MemTotal:/ { n = int($2 / (4 * 1024 * 1024)); print (n < 1 ? 1 : n) }' /proc/meminfo)
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: pre-built documentation, optional ("If you need the documentation") ---
