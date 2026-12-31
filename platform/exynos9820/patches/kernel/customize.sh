KERNEL_REPO="https://github.com/GoRhanHee-World/android_kernel_samsung_exynos9820/releases"

REPLACE_KERNEL_BINARIES()
{
    ZIP_LINK="$KERNEL_REPO/download/${TARGET_CODENAME}-20261226/ExtremeKRNL-GoRhanHee-stock-20261226-826d3d49-${TARGET_CODENAME}.zip"
    mkdir -p "$TMP_DIR"
    LOG "- $(basename "$ZIP_LINK") 다운로드 중..."
    curl -L -s -o "$TMP_DIR/krnl.zip" "$ZIP_LINK"

    LOG "- ExtremeKernel 추가 중..."
    echo $WORK_DIR
    rm -f "$WORK_DIR/kernel/"*.img
    unzip -q -j "$TMP_DIR/krnl.zip" \
        "files/boot.img" "files/dtbo.img" "files/dtb.img" \
        -d "$WORK_DIR/kernel"

    rm -rf "$TMP_DIR"
}

REPLACE_KERNEL_BINARIES