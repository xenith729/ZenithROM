KERNEL_REPO="https://github.com/GoRhanHee-World/android_kernel_samsung_exynos9820/releases/download/${TARGET_CODENAME}-20261226"
KERNEL_ZIP="ExtremeKRNL-GoRhanHee-stock-20261226-826d3d49-${TARGET_CODENAME}.zip"
KERNEL_LINK="${KERNEL_REPO}/${KERNEL_ZIP}"

LOG_STEP_IN "- ExtremeKernel 추가 중..."
mkdir -p "$TMP_DIR"

LOG "- $(basename "$KERNEL_LINK") 다운로드 중..."
curl -L -s -o "$TMP_DIR/krnl.zip" "$KERNEL_LINK"

for i in "boot" "dtbo" "dtb"; do
    OUT_NAME="$i"
    [[ "$i" == "dtb" ]] && OUT_NAME="dt"
    LOG "- $i.img 추가 중..."

    unzip -o -q "$TMP_DIR/krnl.zip" "files/$i.img" -d "$TMP_DIR"

    if [[ -f "$WORK_DIR/kernel/$OUT_NAME.img" ]]; then
        rm -f "$WORK_DIR/kernel/$OUT_NAME.img"
    fi

    mv "$TMP_DIR/files/$i.img" "$WORK_DIR/kernel/$OUT_NAME.img"
done
LOG_STEP_OUT

unset KERNEL_REPO KERNEL_ZIP KERNEL_LINK
