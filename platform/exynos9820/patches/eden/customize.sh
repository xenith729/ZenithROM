LOG_STEP_IN "- EDEN 디버그 로깅 수정 중..."

# vendor/build.prop에서 log.tag.EDEN=INFO 제거
VENDOR_BUILD_PROP="$WORK_DIR/vendor/build.prop"
if [ -f "$VENDOR_BUILD_PROP" ]; then
    LOG "- vendor/build.prop에서 \"log.tag.EDEN=INFO\" 제거 중..."
    EVAL "sed -i '/^log\.tag\.EDEN=INFO$/d' \"$VENDOR_BUILD_PROP\""
fi

# system/system/build.prop에서 log.tag.EDEN=INFO 제거
SYSTEM_BUILD_PROP="$WORK_DIR/system/system/build.prop"
if [ -f "$SYSTEM_BUILD_PROP" ]; then
    LOG "- system/system/build.prop에서 \"log.tag.EDEN=INFO\" 제거 중..."
    EVAL "sed -i '/^log\.tag\.EDEN=INFO$/d' \"$SYSTEM_BUILD_PROP\""
fi

LOG_STEP_OUT

LOG_STEP_IN "- libvpl.so 패치 중... (64-bit 전용)"

LIBVPL_64="$WORK_DIR/vendor/lib64/libvpl.so"
PATCH_SCRIPT="$SRC_DIR/platform/exynos2100/patches/eden/patch_libvpl_unload.py"

if [ -f "$LIBVPL_64" ] && [ -f "$PATCH_SCRIPT" ]; then
    LOG "- vendor/lib64/libvpl.so 패치 중... (vplUnload → immediate return)"
    EVAL "python3 \"$PATCH_SCRIPT\" \"$LIBVPL_64\""
else
    if [ ! -f "$LIBVPL_64" ]; then
        LOG "- vendor/lib64/libvpl.so가 존재하지 않습니다. 건너 뜁니다"
    fi
    if [ ! -f "$PATCH_SCRIPT" ]; then
        LOG "- patch_libvpl_unload.py 스크립트가 존재하지 않습니다. 건너 뜁니다"
    fi
fi

LOG_STEP_OUT