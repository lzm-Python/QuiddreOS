#!/usr/bin/env bash
#
# Quiddre Mobile OS 编译脚本
# 在 Linux 机器上执行，支持 init / sync / build / package 四个子命令
#
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AOSP_DIR="${AOSP_DIR:-$HOME/aosp}"
BRANCH="${BRANCH:-android-15.0.0_r1}"
JOBS="${JOBS:-$(nproc)}"
TARGET="quiddre_x86_64"
VARIANT="userdebug"

log() { printf '\033[36m[quiddre]\033[0m %s\n' "$*"; }
die() { printf '\033[31m[error]\033[0m %s\n' "$*" >&2; exit 1; }

check_env() {
    command -v repo >/dev/null || die "未找到 repo，先安装: https://storage.googleapis.com/git-repo-downloads/repo"
    command -v java >/dev/null || die "未找到 JDK，AOSP 需要 JDK 17"
    free -g | awk 'NR==2 { if ($2 < 15) print "警告: 内存 " $2 "G，低于 16G，编译大概率 OOM" }'
    df -h "$HOME" | awk 'NR==2 { gsub("G","",$4); if ($4+0 < 400) print "警告: 可用空间 " $4 "G，建议 400G 以上" }'
}

cmd_init() {
    check_env
    if [ ! -d "$AOSP_DIR/.repo" ]; then
        log "初始化源码树到 $AOSP_DIR"
        mkdir -p "$AOSP_DIR" && cd "$AOSP_DIR"
        repo init -u https://android.googlesource.com/platform/manifest -b "$BRANCH" --depth=1
    fi
    log "同步源码"
    cd "$AOSP_DIR" && repo sync -c -j8 --force-sync --no-clone-bundle --no-tags
    log "完成，磁盘约占用 100G"
}

link_device() {
    log "将 device tree 挂入 AOSP"
    rm -rf "$AOSP_DIR/device/quiddre"
    cp -a "$REPO_ROOT/aosp/device/quiddre" "$AOSP_DIR/device/"
    rm -rf "$AOSP_DIR/vendor/quiddre"
    mkdir -p "$AOSP_DIR/vendor"
    cp -a "$REPO_ROOT/aosp/vendor/quiddre" "$AOSP_DIR/vendor/"
    log "Launcher 与 overlay 源码位于 $REPO_ROOT，通过软链接入"
    ln -sfn "$REPO_ROOT/launcher" "$AOSP_DIR/packages/apps/QuiddreLauncher"
}

cmd_build() {
    link_device
    cd "$AOSP_DIR"
    # shellcheck disable=SC1091
    source build/envsetup.sh
    lunch "${TARGET}-${VARIANT}"
    log "开始编译，并行度 $JOBS"
    make -j"$JOBS" 2>&1 | tee "$REPO_ROOT/build.log"
    log "编译完成，产物: $AOSP_DIR/out/target/product/$TARGET"
}

cmd_package() {
    cd "$AOSP_DIR/out/target/product/$TARGET" || die "没有产物，先执行 build"
    OUT="$REPO_ROOT/dist"
    mkdir -p "$OUT"
    cp system.img vendor.img ramdisk.img kernel "$OUT/" 2>/dev/null || true
    cp -r "$REPO_ROOT/assets" "$OUT/" 2>/dev/null || true
    log "产物已收集到 $OUT"
    ls -lh "$OUT"
}

case "${1:-build}" in
    init)    cmd_init ;;
    build)   cmd_build ;;
    package) cmd_package ;;
    *)       die "用法: $0 {init|build|package}" ;;
esac
