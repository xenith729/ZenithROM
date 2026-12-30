_SED_DELETE_IF_EXISTS()
{
    [ -f "$1" ] || return 0
    sed -i "$2" "$1"
}

# 암호화
LOG "- 암호화 비활성화 중..."
LINE=$(sed -n "/^\/dev\/block\/by-name\/userdata/=" "$WORK_DIR/vendor/etc/fstab.exynos9820")
sed -i "${LINE}s/,fileencryption=ice//g" "$WORK_DIR/vendor/etc/fstab.exynos9820"

# ODE
sed -i -e "/ODE/d" -e "/keydata/d" -e "/keyrefuge/d" "$WORK_DIR/vendor/etc/fstab.exynos9820"

# F2FS
LOG_STEP_IN "- /data 파티션을 F2FS로 설정하는 중..."
FROM="noatime,nosuid,nodev,noauto_da_alloc,discard,journal_checksum,data=ordered,errors=panic"
TO="noatime,nosuid,nodev,discard,usrquota,grpquota,fsync_mode=nobarrier,reserve_root=32768,resgid=5678"
sed -i -e "${LINE}s/ext4/f2fs/g" -e "${LINE}s/$FROM/$TO/g" "$WORK_DIR/vendor/etc/fstab.exynos9820"
LOG_STEP_OUT

# A2DP Offload
LOG_STEP_IN "- A2DP Offload 비활성화 중..."
SET_PROP "system" persist.bluetooth.a2dp_offload.disabled "true"
LOG_STEP_OUT

# SF Flags
LOG_STEP_IN "- SF 속성 설정 중..."
SET_PROP "vendor" "debug.sf.latch_unsignaled" "1"
SET_PROP "vendor" "debug.sf.high_fps_late_app_phase_offset_ns" "0"
SET_PROP "vendor" "debug.sf.high_fps_late_sf_phase_offset_ns" "0"
LOG_STEP_OUT

# HFR
LOG_STEP_IN "- HFR 비활성화 중..."
SET_PROP "vendor" "debug.sf.show_refresh_rate_overlay_render_rate" "true"
SET_PROP "vendor" "ro.surface_flinger.game_default_frame_rate_override" "60"
SET_PROP "vendor" "ro.surface_flinger.enable_frame_rate_override" "false"
SET_PROP "vendor" "ro.surface_flinger.use_content_detection_for_refresh_rate" "false"
LOG_STEP_OUT

# Vulkan
LOG_STEP_IN "- Vulkan 활성화 중..."
SET_PROP "vendor" "ro.hwui.use_vulkan" "true"
SET_PROP "vendor" "debug.hwui.use_hint_manager" "true"
LOG_STEP_OUT

# DPI
LOG_STEP_IN "- 벤더 디스플레이 프롭 수정 중..."
if [ "$(GET_PROP "vendor" "ro.sf.lcd_density")" ]; then
    SET_PROP "vendor" "ro.sf.init.lcd_density" "$(GET_PROP "vendor" "ro.sf.lcd_density")"
else
    ABORT "벤더에 ro.sf.lcd_density 프롭이 존재하지 않습니다."
fi
LOG_STEP_OUT

# Vendor 권한
LOG "- 벤더 권한 패치 중..."
sed -i '$d' "$WORK_DIR/vendor/etc/permissions/handheld_core_hardware.xml"
{
    echo ""
    echo "    <!-- Indicate support for the Android security model per the CDD. -->"
    echo "    <feature name=\"android.hardware.security.model.compatible\"/>"
    echo ""
    echo "    <!--  Feature to specify if the device supports controls.  -->"
    echo "    <feature name=\"android.software.controls\"/>"
    echo "</permissions>"
} >> "$WORK_DIR/vendor/etc/permissions/handheld_core_hardware.xml"

# 순정 Bluetooth 프로필
LOG_STEP_IN "- 순정 Bluetooth 프로필 설정 중..."
SET_PROP "product" "bluetooth.profile.asha.central.enabled" "true"
SET_PROP "product" "bluetooth.profile.a2dp.source.enabled" "true"
SET_PROP "product" "bluetooth.profile.avrcp.target.enabled" "true"
SET_PROP "product" "bluetooth.profile.bap.broadcast.assist.enabled" "false"
SET_PROP "product" "bluetooth.profile.bap.broadcast.source.enabled" "false"
SET_PROP "product" "bluetooth.profile.bap.unicast.client.enabled" "false"
SET_PROP "product" "bluetooth.profile.bas.client.enabled" "false"
SET_PROP "product" "bluetooth.profile.csip.set_coordinator.enabled" "false"
SET_PROP "product" "bluetooth.profile.gatt.enabled" "true"
SET_PROP "product" "bluetooth.profile.hap.client.enabled" "false"
SET_PROP "product" "bluetooth.profile.hfp.ag.enabled" "true"
SET_PROP "product" "bluetooth.profile.hid.device.enabled" "true"
SET_PROP "product" "bluetooth.profile.hid.host.enabled" "true"
SET_PROP "product" "bluetooth.profile.map.server.enabled" "true"
SET_PROP "product" "bluetooth.profile.mcp.server.enabled" "false"
SET_PROP "product" "bluetooth.profile.opp.enabled" "false"
SET_PROP "product" "bluetooth.profile.pan.nap.enabled" "true"
SET_PROP "product" "bluetooth.profile.pan.panu.enabled" "true"
SET_PROP "product" "bluetooth.profile.pbap.server.enabled" "true"
SET_PROP "product" "bluetooth.profile.sap.server.enabled" "true"
SET_PROP "product" "bluetooth.profile.ccp.server.enabled" "false"
SET_PROP "product" "bluetooth.profile.vcp.controller.enabled" "false"

# Codec2
EVAL "uniq \"$WORK_DIR/system/system/build.prop\" \"$WORK_DIR/system/system/tmp\" && mv -f \"$WORK_DIR/system/system/tmp\" \"$WORK_DIR/system/system/build.prop\""
LOG "- /system/system/build.prop에서 \"debug.codec2.stop_hal_before_surface\" 프롭에 대한 값을 \"1\"으로 추가하는 중..."
EVAL "sed -i \"/spatializer_enabled=true/a debug.codec2.stop_hal_before_surface=1\" \"$WORK_DIR/system/system/build.prop\""
EVAL "sed -i \"/stop_hal_before_surface/i ro.audio.spatializer_enabled=true\" \"$WORK_DIR/system/system/build.prop\""
EVAL "sed -i \"/PRODUCT_SYSTEM_DEFAULT_PROPERTIES/a ####################################\" \"$WORK_DIR/system/system/build.prop\""

# reboot_on_failure 비활성화
LOG_STEP_IN "- reboot_on_failure 비활성화 중..."
_SED_DELETE_IF_EXISTS "$WORK_DIR/system/system/etc/init/netbpfload.rc" "/reboot_on_failure[[:space:]][[:space:]]*reboot,netbpfload-missing/d"
_SED_DELETE_IF_EXISTS "$WORK_DIR/system/system/etc/init/vold.rc" "/reboot_on_failure[[:space:]][[:space:]]*reboot,vold-failed/d"
LOG_STEP_OUT

# ueventd.rc 위치 업데이트
LOG_STEP_IN "- ueventd.rc 수정 중..."
if [ -f "$WORK_DIR/vendor/ueventd.rc" ]; then
    if [ ! -f "$WORK_DIR/vendor/etc/ueventd.rc" ]; then
        cp -p "$WORK_DIR/vendor/ueventd.rc" "$WORK_DIR/vendor/etc/ueventd.rc"
    fi
    rm -f "$WORK_DIR/vendor/ueventd.rc"
    SET_METADATA "vendor" "etc/ueventd.rc" 0 0 644 "u:object_r:vendor_configs_file:s0"
fi
LOG_STEP_OUT

# gralloc2 지원
LOG_STEP_IN "- gralloc2 지원 추가 중..."
HEX_PATCH "$WORK_DIR/system/system/lib64/libui.so" "1f8c0071ac030054" "1f8c00711f2003d5"
HEX_PATCH "$WORK_DIR/system/system/lib64/libui.so" "1f8c0071ac050054" "1f8c00711f2003d5"
HEX_PATCH "$WORK_DIR/system/system/lib64/libui.so" "1f8c00716c000054" "1f8c00711f2003d5"
LOG_STEP_OUT

# /metadata 지원
LOG_STEP_IN "- /metadata tmpfs 마운트 지원 추가 중..."
if [ -f "$WORK_DIR/system/system/etc/init/aconfigd.rc" ] && ! grep -q "mount tmpfs tmpfs /metadata" "$WORK_DIR/system/system/etc/init/aconfigd.rc"; then
    sed -i '/^on early-init$/a\    mount tmpfs tmpfs /metadata nodev noexec nosuid mode=0755,uid=0,gid=1000\n    restorecon /metadata' "$WORK_DIR/system/system/etc/init/aconfigd.rc"
fi
LOG_STEP_OUT

unset -f _FOR_EACH_EXYNOS_INIT _SED_DELETE_IF_EXISTS
