# /system/build.prop 수정
LOG_STEP_IN "- /system/build.prop에서 A2DP Offload 비활성화 중..."
SET_PROP "system" persist.bluetooth.a2dp_offload.disabled "true"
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

# GPU 클럭 부스트
LOG "- /vendor/etc/hyper/config_vendor.json에서 GPU 전환 클럭을 433 MHz로 패치 중..."
sed -i '/"Hint": "SF_GPU_MINLOCK"/,/"Value"/s/"40%"/"433000"/' "$WORK_DIR/vendor/etc/hyper/config_vendor.json"
if ! grep -A 7 '"Hint": "SF_GPU_MINLOCK"' "$WORK_DIR/vendor/etc/hyper/config_vendor.json" | grep -q '"433000"'; then
    ABORT "/vendor/etc/hyper/config_vendor.json을 패치하는 데 실패했습니다."
fi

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
