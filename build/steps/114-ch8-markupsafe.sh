# --- block 0 ---
pip3 wheel -w dist --no-cache-dir --no-build-isolation --no-deps $PWD
# --- block 1 ---
pip3 install --no-index --find-links dist Markupsafe
