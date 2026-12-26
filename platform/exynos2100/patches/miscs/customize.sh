_FOR_EACH_EXYNOS_INIT()
{
    local SED_EXPR="$1"
    local INIT_RC

    for INIT_RC in \
        "$WORK_DIR/vendor/etc/init/init.exynos2100.rc"; do
        _SED_DELETE_IF_EXISTS "$INIT_RC" "$SED_EXPR"
    done
}

_SED_DELETE_IF_EXISTS()
{
    [ -f "$1" ] || return 0
    sed -i "$2" "$1"
}

# 암호화
LOG "- 암호화 비활성화 중..."
LINE=$(sed -n "/^\/dev\/block\/by-name\/userdata/=" "$WORK_DIR/vendor/etc/fstab.exynos2100")
sed -i "${LINE}s/,fileencryption=aes-256-xts:aes-256-cts:v2//g" "$WORK_DIR/vendor/etc/fstab.exynos2100"

# ODE
sed -i -e "/ODE/d" -e "/keydata/d" -e "/keyrefuge/d" "$WORK_DIR/vendor/etc/fstab.exynos2100"

# DPI
LOG_STEP_IN "- 벤더 디스플레이 프롭 수정 중..."
if [ "$(GET_PROP "vendor" "ro.sf.lcd_density")" ]; then
    SET_PROP "vendor" "ro.sf.init.lcd_density" "$(GET_PROP "vendor" "ro.sf.lcd_density")"
else
    ABORT "벤더에 ro.sf.lcd_density 프롭이 존재하지 않습니다."
fi
LOG_STEP_OUT

# Codec2
EVAL "uniq \"$WORK_DIR/system/system/build.prop\" \"$WORK_DIR/system/system/tmp\" && mv -f \"$WORK_DIR/system/system/tmp\" \"$WORK_DIR/system/system/build.prop\""
LOG "- /system/system/build.prop에서 \"debug.codec2.stop_hal_before_surface\" 프롭에 대한 값을 \"1\"으로 추가하는 중..."
EVAL "sed -i \"/spatializer_enabled=true/a debug.codec2.stop_hal_before_surface=1\" \"$WORK_DIR/system/system/build.prop\""
EVAL "sed -i \"/stop_hal_before_surface/i ro.audio.spatializer_enabled=true\" \"$WORK_DIR/system/system/build.prop\""
EVAL "sed -i \"/PRODUCT_SYSTEM_DEFAULT_PROPERTIES/a ####################################\" \"$WORK_DIR/system/system/build.prop\""

# Vulkan
LOG_STEP_IN "- Vulkan 비활성화 중..."
SET_PROP "system" "debug.hwui.renderer" "skiagl"
LOG_STEP_OUT

# reboot_on_failure 비활성화
LOG_STEP_IN "- reboot_on_failure 비활성화 중..."
_SED_DELETE_IF_EXISTS "$WORK_DIR/system/system/etc/init/netbpfload.rc" "/reboot_on_failure[[:space:]][[:space:]]*reboot,netbpfload-missing/d"
_SED_DELETE_IF_EXISTS "$WORK_DIR/system/system/etc/init/vold.rc" "/reboot_on_failure[[:space:]][[:space:]]*reboot,vold-failed/d"
LOG_STEP_OUT

# vendor 프롭 수정
LOG_STEP_IN "- 유효하지 않은 vendor 속성 제거 중..."
_SED_DELETE_IF_EXISTS "$WORK_DIR/vendor/build.prop" "/^\(net\.dns1\|net\.dns2\|persist\.demo\.hdmirotationlock\|ro\.em\.version\|vendor\.hwc\.exynos\.vsync_mode\|ro\.smps\.enable\|security\.securehw\.available\|security\.securenvm\.available\|ro\.apk_verity\.mode\)=/d"
_FOR_EACH_EXYNOS_INIT "/setprop persist\.rmnet\.mux /d"
_FOR_EACH_EXYNOS_INIT "/setprop persist\.rmnet\.data\.enable /d"
_FOR_EACH_EXYNOS_INIT "/setprop persist\.data\.wda\.enable /d"
_FOR_EACH_EXYNOS_INIT "/setprop persist\.data\.df\.agg\.dl_pkt /d"
_FOR_EACH_EXYNOS_INIT "/setprop persist\.data\.df\.agg\.dl_size /d"
_FOR_EACH_EXYNOS_INIT "/setprop ro\.crypto\.fuse_sdcard /d"
LOG_STEP_OUT

# ueventd.rc 위치 업데이트
LOG_STEP_IN "- ueventd.rc 수정 중..."
if [ -f "$WORK_DIR/vendor/ueventd.rc" ] &&
    [ ! -f "$WORK_DIR/vendor/etc/ueventd.rc" ]; then
    cp -p "$WORK_DIR/vendor/ueventd.rc" "$WORK_DIR/vendor/etc/ueventd.rc"
    DELETE_FROM_WORK_DIR "vendor" "ueventd.rc"
    SET_METADATA "vendor" "etc/ueventd.rc" 0 0 644 "u:object_r:vendor_configs_file:s0"
fi
LOG_STEP_OUT

unset -f _FOR_EACH_EXYNOS_INIT _SED_DELETE_IF_EXISTS
