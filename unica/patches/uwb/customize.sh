TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"
TARGET_HAS_UWB="$(test -f "$FW_DIR/$TARGET_FIRMWARE_PATH/vendor/etc/permissions/android.hardware.uwb.xml" && echo "true" || echo "false")"

# 타겟 디바이스 블롭 추가 또는 제거
if $TARGET_HAS_UWB; then
    LOG "UWB 관련 블롭 추가 중..."
    ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/etc/libuwb-cal.conf" 0 0 644 "u:object_r:system_file:s0"
    ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/etc/pp_model.tflite" 0 0 644 "u:object_r:system_file:s0"
else
    LOG "UWB 관련 블롭 제거 중..."
    DELETE_FROM_WORK_DIR "product" "overlay/UwbRROverlay.apk"
    DELETE_FROM_WORK_DIR "vendor" "bin/hw/vendor.samsung.hardware.uwb@1.0-service"
    DELETE_FROM_WORK_DIR "vendor" "etc/init/init.vendor.uwb.rc"
    DELETE_FROM_WORK_DIR "vendor" "etc/init/nxp-uwb-service.rc"
    DELETE_FROM_WORK_DIR "vendor" "etc/init/vendor.samsung.hardware.uwb@1.0-service.rc"
    DELETE_FROM_WORK_DIR "vendor" "etc/libuwb-countrycode.conf"
    DELETE_FROM_WORK_DIR "vendor" "etc/libuwb-feature.conf"
    DELETE_FROM_WORK_DIR "vendor" "etc/libuwb-nxp.conf"
    DELETE_FROM_WORK_DIR "vendor" "etc/libuwb-uci.conf"
    DELETE_FROM_WORK_DIR "vendor" "etc/permissions/android.hardware.uwb.xml"
    DELETE_FROM_WORK_DIR "vendor" "etc/permissions/samsung.hardware.uwb.xml"
    DELETE_FROM_WORK_DIR "vendor" "etc/uwb_key"
    DELETE_FROM_WORK_DIR "vendor" "etc/vintf/manifest/uwb-service.xml"
    DELETE_FROM_WORK_DIR "vendor" "etc/vintf/manifest/vendor.samsung.hardware.uwb@1.0-service.xml"
    DELETE_FROM_WORK_DIR "vendor" "firmware/uwb"
    DELETE_FROM_WORK_DIR "vendor" "lib64/uwb_uci.hal.so"
    DELETE_FROM_WORK_DIR "vendor" "overlay/UwbRROverlay_gsi.apk"
fi

unset TARGET_FIRMWARE_PATH TARGET_HAS_UWB