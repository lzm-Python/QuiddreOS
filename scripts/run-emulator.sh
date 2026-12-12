#!/usr/bin/env bash
#
# Quiddre Mobile OS 模拟器启动脚本
# 用编译产物直接启动完整系统，不依赖任何真机
#
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PRODUCT_OUT="${PRODUCT_OUT:-$HOME/aosp/out/target/product/quiddre_x86_64}"
EMULATOR="${EMULATOR:-$ANDROID_HOME/emulator/emulator}"
AVD="${AVD:-quiddre}"
MEM="${MEM:-4096}"

[ -d "$PRODUCT_OUT" ] || { echo "找不到产物目录 $PRODUCT_OUT，先执行 scripts/build.sh build"; exit 1; }
[ -x "$EMULATOR" ] || { echo "找不到 emulator，检查 ANDROID_HOME"; exit 1; }

if [ ! -d "$HOME/.android/avd/$AVD.avd" ]; then
    echo "首次运行，创建 AVD: $AVD"
    echo no | "$ANDROID_HOME/cmdline-tools/latest/bin/avdmanager" create avd -n "$AVD" -k "system-images;android-35;default;x86_64" --device pixel_6 || true
fi

echo "启动 Quiddre Mobile OS，内存 ${MEM}M"
exec "$EMULATOR" -avd "$AVD" \
    -sysdir "$PRODUCT_OUT" \
    -kernel "$PRODUCT_OUT/kernel" \
    -ramdisk "$PRODUCT_OUT/ramdisk.img" \
    -system "$PRODUCT_OUT/system.img" \
    -vendor "$PRODUCT_OUT/vendor.img" \
    -memory "$MEM" \
    -no-snapshot \
    -no-boot-anim \
    "$@"
