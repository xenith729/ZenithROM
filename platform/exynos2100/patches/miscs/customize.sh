# fstab 수정
LOG_STEP_IN "- /vendor/etc/fstab.exynos2100 수정 중..."
LINE=$(sed -n "/^\/dev\/block\/by-name\/userdata/=" "$WORK_DIR/vendor/etc/fstab.exynos2100")
sed -i "${LINE}s/,fileencryption=aes-256-xts:aes-256-cts:v2//g" "$WORK_DIR/vendor/etc/fstab.exynos2100"
sed -i -e "/ODE/d" -e "/keydata/d" -e "/keyrefuge/d" "$WORK_DIR/vendor/etc/fstab.exynos2100"
LOG_STEP_OUT

# DPI 수정
if [ -z "$(GET_PROP "vendor" "ro.sf.init.lcd_density")" ]; then
    LOG_STEP_IN "- /vendor/build.prop에서 ro.sf.init.lcd_density 값을 추가하는 중..."
    if [ "$(GET_PROP "vendor" "ro.sf.lcd_density")" ]; then
        SET_PROP "vendor" "ro.sf.init.lcd_density" "$(GET_PROP "vendor" "ro.sf.lcd_density")"
    else
        ABORT "벤더에 ro.sf.lcd_density 프롭이 존재하지 않습니다."
    fi
    LOG_STEP_OUT
fi

# Codec2 수정
EVAL "uniq \"$WORK_DIR/system/system/build.prop\" \"$WORK_DIR/system/system/tmp\" && mv -f \"$WORK_DIR/system/system/tmp\" \"$WORK_DIR/system/system/build.prop\""
LOG "- /system/system/build.prop에서 \"debug.codec2.stop_hal_before_surface\" 프롭에 대한 값을 \"1\"으로 추가하는 중..."
EVAL "sed -i \"/spatializer_enabled=true/a debug.codec2.stop_hal_before_surface=1\" \"$WORK_DIR/system/system/build.prop\""
EVAL "sed -i \"/stop_hal_before_surface/i ro.audio.spatializer_enabled=true\" \"$WORK_DIR/system/system/build.prop\""
EVAL "sed -i \"/PRODUCT_SYSTEM_DEFAULT_PROPERTIES/a ####################################\" \"$WORK_DIR/system/system/build.prop\""

# Vulkan 비활성화
LOG_STEP_IN "- /system/build.prop에서 Vulkan 비활성화 중..."
SET_PROP "system" "debug.hwui.renderer" "skiagl"
LOG_STEP_OUT

# vendor 프롭 및 init 설정 수정
LOG_STEP_IN "- /vendor/build.prop에서 유효하지 않은 속성 제거 중..."
if [ -f "$WORK_DIR/vendor/build.prop" ]; then
    sed -i '/^\(net\.dns1\|net\.dns2\|persist\.demo\.hdmirotationlock\|ro\.em\.version\|vendor\.hwc\.exynos\.vsync_mode\|ro\.smps\.enable\|security\.securehw\.available\|security\.securenvm\.available\|ro\.apk_verity\.mode\)=/d' "$WORK_DIR/vendor/build.prop"
fi
if [ -f "$WORK_DIR/vendor/etc/init/init.exynos2100.rc" ]; then
    sed -i '/setprop \(persist\.rmnet\.mux\|persist\.rmnet\.data\.enable\|persist\.data\.wda\.enable\|persist\.data\.df\.agg\.dl_pkt\|persist\.data\.df\.agg\.dl_size\|ro\.crypto\.fuse_sdcard\) /d' "$WORK_DIR/vendor/etc/init/init.exynos2100.rc"
fi
LOG_STEP_OUT

# ueventd.rc 위치 업데이트
LOG_STEP_IN "- /vendor/ueventd.rc를 /vendor/etc/ueventd.rc로 이동하는 중..."
if [ -f "$WORK_DIR/vendor/ueventd.rc" ]; then
    if [ ! -f "$WORK_DIR/vendor/etc/ueventd.rc" ]; then
        cp -p "$WORK_DIR/vendor/ueventd.rc" "$WORK_DIR/vendor/etc/ueventd.rc"
    fi
    rm -f "$WORK_DIR/vendor/ueventd.rc"
    SET_METADATA "vendor" "etc/ueventd.rc" 0 0 644 "u:object_r:vendor_configs_file:s0"
fi
LOG_STEP_OUT
