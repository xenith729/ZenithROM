LOG_STEP_IN "- EDEN 디버그 로깅 수정 중..."
# vendor/build.prop에서 log.tag.EDEN=INFO 제거
LOG "- /vendor/build.prop에서 \"log.tag.EDEN=INFO\" 제거 중..."
EVAL "sed -i '/^log\.tag\.EDEN=INFO$/d' \"$WORK_DIR/vendor/build.prop\""

# system/system/build.prop에서 log.tag.EDEN=INFO 제거
LOG "- /system/system/build.prop에서 \"log.tag.EDEN=INFO\" 제거 중..."
EVAL "sed -i '/^log\.tag\.EDEN=INFO$/d' \"$WORK_DIR/system/system/build.prop\""
LOG_STEP_OUT

LOG_STEP_IN "- libvpl.so 패치 중... (64-bit 전용)"
if [ -f "$WORK_DIR/vendor/lib64/libvpl.so" ] && [ -f "$SRC_DIR/platform/exynos9820/patches/eden/patch_libvpl_unload.py" ]; then
    LOG "- /vendor/lib64/libvpl.so 패치 중..."
    EVAL "python3 \"$SRC_DIR/platform/exynos9820/patches/eden/patch_libvpl_unload.py\" \"$WORK_DIR/vendor/lib64/libvpl.so\""
else
    if [ ! -f "$WORK_DIR/vendor/lib64/libvpl.so" ]; then
        LOG "- /vendor/lib64/libvpl.so가 존재하지 않습니다. 건너 뜁니다"
    fi
    if [ ! -f "$SRC_DIR/platform/exynos9820/patches/eden/patch_libvpl_unload.py" ]; then
        LOG "- patch_libvpl_unload.py 스크립트가 존재하지 않습니다. 건너 뜁니다"
    fi
fi
LOG_STEP_OUT