KERNEL_REPO="https://github.com/GoRhanHee-World/android_kernel_samsung_exynos9820/releases/download/${TARGET_CODENAME}"
KERNEL_ZIP=$(find "$ZIP_DIR" -maxdepth 1 -name "ExtremeKRNL-GoRhanHee-stock-20261226-*-${TARGET_CODENAME}.zip" -print -quit)
KERNEL_LINK="${KERNEL_REPO}/${KERNEL_ZIP##*/}"

LOG_STEP_IN "- ExtremeKernel 추가 중..."
mkdir -p "$TMP_DIR"

LOG "- $(basename "$KERNEL_LINK") 다운로드 중..."
curl -L -s -o "$TMP_DIR/krnl.zip" "$ZIP_LINK"

for i in "boot" "dtbo" "dtb"; do
    LOG "- $i.img 추가 중..."

    unzip -o -q "$TMP_DIR/krnl.zip" "files/$i.img" -d "$TMP_DIR"

    if [[ -f "$WORK_DIR/kernel/$i.img" ]]; then
        rm -f "$WORK_DIR/kernel/$i.img"
    fi

    mv "$TMP_DIR/files/$i.img" "$WORK_DIR/kernel/$i.img"
done
LOG_STEP_OUT