# 타겟 디바이스 블롭 추가 또는 제거
if $TARGET_HAS_UWB; then
    ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" \
        "system/etc/libuwb-cal.conf" 0 0 644 "u:object_r:system_file:s0"
    ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" \
        "system/etc/pp_model.tflite" 0 0 644 "u:object_r:system_file:s0"
else
    DELETE_FROM_WORK_DIR "product" "overlay/UwbRROverlay.apk"
    DELETE_FROM_WORK_DIR "system" "system/app/UwbTest/UwbTest.apk"
fi
