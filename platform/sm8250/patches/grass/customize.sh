case "$TARGET_CODENAME" in
    c2q) KERNEL_RELEASE="c2q-20261011-121624" ;;
    c1q) KERNEL_RELEASE="c1q-20261011-122221" ;;
    z3q) KERNEL_RELEASE="z3q-20261010-115117" ;;
    y2q) KERNEL_RELEASE="y2q-20261010-114605" ;;
    x1q) KERNEL_RELEASE="x1q-20261010-114954" ;;
    *) LOGE "지원하지 않는 모델입니다: $TARGET_CODENAME"; return 1 2>/dev/null || exit 1 ;;
esac
KERNEL_REPO="https://github.com/AstroByteX-Code/android_kernel_samsung_sm8250/releases/download/$KERNEL_RELEASE"
LOG_STEP_IN "- 커널 이미지 다운로드 중..."
if [ -f "$WORK_DIR/kernel/boot.img" ]; then
    rm -f "$WORK_DIR/kernel/boot.img"
fi
if [ -f "$WORK_DIR/kernel/dtbo.img" ]; then
    rm -f "$WORK_DIR/kernel/dtbo.img"
fi

DOWNLOAD_FILE "$KERNEL_REPO/boot.img" "$WORK_DIR/kernel/boot.img"
DOWNLOAD_FILE "$KERNEL_REPO/dtbo.img" "$WORK_DIR/kernel/dtbo.img"
unset KERNEL_REPO KERNEL_RELEASE
LOG_STEP_OUT