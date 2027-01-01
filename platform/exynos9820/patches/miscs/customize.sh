# /system/build.prop 수정
LOG_STEP_IN "- /system/build.prop에서 A2DP Offload 비활성화 중..."
SET_PROP "system" persist.bluetooth.a2dp_offload.disabled "true"
EVAL "uniq \"$WORK_DIR/system/system/build.prop\" \"$WORK_DIR/system/system/tmp\" && mv -f \"$WORK_DIR/system/system/tmp\" \"$WORK_DIR/system/system/build.prop\""
LOG "- /system/system/build.prop에서 \"debug.codec2.stop_hal_before_surface\" 프롭에 대한 값을 \"1\"으로 추가하는 중..."
EVAL "sed -i \"/spatializer_enabled=true/a debug.codec2.stop_hal_before_surface=1\" \"$WORK_DIR/system/system/build.prop\""
EVAL "sed -i \"/stop_hal_before_surface/i ro.audio.spatializer_enabled=true\" \"$WORK_DIR/system/system/build.prop\""
EVAL "sed -i \"/PRODUCT_SYSTEM_DEFAULT_PROPERTIES/a ####################################\" \"$WORK_DIR/system/system/build.prop\""
LOG_STEP_OUT

# 순정 Bluetooth 프로필
LOG_STEP_IN "- /product/etc/build.prop에서 순정 Bluetooth 속성 설정 중..."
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
LOG_STEP_OUT

# /vendor/build.prop 수정
LOG_STEP_IN "- /vendor/build.prop에서 속성 설정 중..."
# SurfaceFlinger
SET_PROP "vendor" "debug.sf.latch_unsignaled" "1"
SET_PROP "vendor" "debug.sf.high_fps_late_app_phase_offset_ns" "0"
SET_PROP "vendor" "debug.sf.high_fps_late_sf_phase_offset_ns" "0"
# HFR 비활성화
SET_PROP "vendor" "debug.sf.show_refresh_rate_overlay_render_rate" "true"
SET_PROP "vendor" "ro.surface_flinger.game_default_frame_rate_override" "60"
SET_PROP "vendor" "ro.surface_flinger.enable_frame_rate_override" "false"
SET_PROP "vendor" "ro.surface_flinger.use_content_detection_for_refresh_rate" "false"
# Vulkan 활성화
SET_PROP "vendor" "ro.hwui.use_vulkan" "true"
SET_PROP "vendor" "debug.hwui.use_hint_manager" "true"
LOG_STEP_OUT

# DPI 수정
if [ -z "$(GET_PROP "vendor" "ro.sf.init.lcd_density")" ]; then
    LOG_STEP_IN "- /vendor/build.prop에 ro.sf.init.lcd_density 값을 추가하는 중..."
    if [ "$(GET_PROP "vendor" "ro.sf.lcd_density")" ]; then
        SET_PROP "vendor" "ro.sf.init.lcd_density" "$(GET_PROP "vendor" "ro.sf.lcd_density")"
    else
        ABORT "벤더에 ro.sf.lcd_density 프롭이 존재하지 않습니다."
    fi
    LOG_STEP_OUT
fi

# /vendor/odm/etc/build.prop에 32-bit 지원 제거
LOG_STEP_IN "- /vendor/odm/etc/build.prop에서 32-bit 지원 제거 중..."
touch "$WORK_DIR/vendor/odm/etc/build.prop"

for prop in \
    "ro.odm.product.cpu.abilist=arm64-v8a" \
    "ro.odm.product.cpu.abilist32=" \
    "ro.odm.product.cpu.abilist64=arm64-v8a" \
    "ro.zygote=zygote64" \
    "dalvik.vm.dex2oat64.enabled=true"
do
    key="${prop%%=*}"
    if grep -q "^${key}=" "$WORK_DIR/vendor/odm/etc/build.prop"; then
        sed -i "s|^${key}=.*|${prop}|" "$WORK_DIR/vendor/odm/etc/build.prop"
    else
        echo "$prop" >> "$WORK_DIR/vendor/odm/etc/build.prop"
    fi
done
LOG_STEP_OUT

# Vendor 권한
LOG "- /vendor/etc/permissions/handheld_core_hardware.xml에서 벤더 권한 패치 중..."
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

# 물리 키 동작 수정
LOG_STEP_IN "물리 키 동작 수정 중..."
# 스크린샷 수정
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/rune/InputRune.smali" "replace" \
    '<clinit>()V' \
    'sput-boolean v5, Lcom/samsung/android/rune/InputRune;->PWM_KEY_COMBINATION_SCREENSHOT_SIDE_KEY:Z' \
    'sput-boolean v6, Lcom/samsung/android/rune/InputRune;->PWM_KEY_COMBINATION_SCREENSHOT_SIDE_KEY:Z' || return 1
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/input/KeyGestureController.smali" "replace" \
    'createKeyGestureEvent(I[IIIIIILandroid/hardware/input/AppLaunchData;[JZ)Landroid/hardware/input/AidlKeyGestureEvent;' \
    'sget-boolean p0, Lcom/samsung/android/rune/InputRune;->PWM_KEY_COMBINATION_GLOBAL_ACTION:Z' \
    'sget-boolean p0, Lcom/samsung/android/rune/InputRune;->PWM_KEY_COMBINATION_SCREENSHOT_SIDE_KEY:Z' || return 1
# Bixby 키 수정
sed -i "s/WINK/VOICE_ASSIST/g" "$WORK_DIR/system/system/usr/keylayout/Generic_internal.kl"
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

# gralloc2 지원
LOG_STEP_IN "- /system/lib64/libui.so에 gralloc2 지원 추가 중..."
HEX_PATCH "$WORK_DIR/system/system/lib64/libui.so" "1f8c0071ac030054" "1f8c00711f2003d5"
HEX_PATCH "$WORK_DIR/system/system/lib64/libui.so" "1f8c0071ac050054" "1f8c00711f2003d5"
HEX_PATCH "$WORK_DIR/system/system/lib64/libui.so" "1f8c00716c000054" "1f8c00711f2003d5"
LOG_STEP_OUT

# /metadata tmpfs 마운트 지원
LOG_STEP_IN "- /system/etc/init/aconfigd.rc에서 /metadata tmpfs 마운트 지원 추가 중..."
sed -i '/^on early-init$/a\    mount tmpfs tmpfs /metadata nodev noexec nosuid mode=0755,uid=0,gid=1000\n    restorecon /metadata' "$WORK_DIR/system/system/etc/init/aconfigd.rc"
LOG_STEP_OUT

# fs-verity 비활성화
LOG_STEP_IN "- /system/framework/services.jar에서 fs-verity 비활성화 중..."
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali_classes2/com/android/server/security/FileIntegrity.smali" "null" \
    "setUpFsVerity(Landroid/os/ParcelFileDescriptor;)V"
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali_classes2/com/android/server/security/FileIntegrity.smali" "null" \
    "setUpFsVerity(Ljava/io/File;)V"
LOG_STEP_OUT
