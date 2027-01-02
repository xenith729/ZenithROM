# CoreRune에서 더 나은 디바이스/모델 감지
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/rune/CoreRune.smali" "replace" \
    '<clinit>()V' \
    'ro.product.model' \
    'ro.product.vendor.model'
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/rune/CoreRune.smali" "replace" \
    '<clinit>()V' \
    'ro.product.device' \
    'ro.product.vendor.device'

# RescueParty 비활성화
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/SecRescueParty.smali" "null" \
    'secRescuePartyRegisterHealthObserver(Landroid/content/Context;)V'

# FreecessController에서 더 나은 모델 감지
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/am/FreecessController.smali" "replace" \
    '<clinit>()V' \
    'ro.product.model' \
    'ro.product.vendor.model'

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

# OMX 패치
LOG "- /vendor/etc/seccomp_policy/samsung.software.media.c2-base-policy에 OMX 패치 적용 중..."
FILE="$WORK_DIR/vendor/etc/seccomp_policy/samsung.software.media.c2-base-policy"
if [ -f "$FILE" ]; then
    LOG "- mremap 규칙 업데이트 중..."
    RULE="mremap: arg3 == 3 || arg3 == MREMAP_MAYMOVE"
    sed -i 's/^mremap: arg3 == 3$/'"$RULE"'/' "$FILE"
    grep -qxF "$RULE" "$FILE" || echo "$RULE" >> "$FILE"
fi

# ueventd.rc 위치 업데이트
if [ -f "$WORK_DIR/vendor/ueventd.rc" ]; then
    if [ ! -f "$WORK_DIR/vendor/etc/ueventd.rc" ]; then
        LOG "- /vendor/ueventd.rc를 /vendor/etc/ueventd.rc로 이동하는 중..."
        cp -p "$WORK_DIR/vendor/ueventd.rc" "$WORK_DIR/vendor/etc/ueventd.rc"
    fi
    rm -f "$WORK_DIR/vendor/ueventd.rc"
    SET_METADATA "vendor" "etc/ueventd.rc" 0 0 644 "u:object_r:vendor_configs_file:s0"
fi

# DPI 수정
if [ -z "$(GET_PROP "vendor" "ro.sf.init.lcd_density")" ]; then
    if [ "$(GET_PROP "vendor" "ro.sf.lcd_density")" ]; then
        LOG "- /vendor/build.prop에 ro.sf.init.lcd_density 값 추가 중..."
        SET_PROP "vendor" "ro.sf.init.lcd_density" "$(GET_PROP "vendor" "ro.sf.lcd_density")"
    else
        ABORT "벤더에 ro.sf.lcd_density 프롭이 존재하지 않습니다."
    fi
fi

# Codec2 수정
EVAL "uniq \"$WORK_DIR/system/system/build.prop\" \"$WORK_DIR/system/system/tmp\" && mv -f \"$WORK_DIR/system/system/tmp\" \"$WORK_DIR/system/system/build.prop\""
LOG "- /system/system/build.prop에서 Codec2 프롭 추가 중..."
EVAL "sed -i -e '/spatializer_enabled=true/a debug.codec2.stop_hal_before_surface=1' -e '/stop_hal_before_surface/i ro.audio.spatializer_enabled=true' -e '/PRODUCT_SYSTEM_DEFAULT_PROPERTIES/a ####################################' \"$WORK_DIR/system/system/build.prop\""

# engmode 수정
LOG "- engmode 블롭 추가 중..."
DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.security.engmode-V1-ndk.so"
ADD_TO_WORK_DIR "r11sxxx" "system" "lib64/lib.engmode.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "r11sxxx" "system" "lib64/lib.engmodejni.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "r11sxxx" "system" "lib64/vendor.samsung.hardware.security.engmode@1.0.so" 0 0 644 "u:object_r:system_lib_file:s0"

# 엣지 라이팅 코너 굴곡 수정
SET_PROP "system" "ro.factory.model" "$(GET_PROP "vendor" "ro.product.vendor.model")"

# OEM 잠금 해제 비활성화
SET_PROP_IF_DIFF "vendor" "ro.oem_unlock_supported" "0"

# FRP 비활성화
SET_PROP "vendor" "ro.frp.pst" ""
SET_PROP "product" "ro.frp.pst" ""
