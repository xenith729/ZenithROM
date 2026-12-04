# 타겟 디바이스 블롭 추가
if $TARGET_HAS_UWB; then
    ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" \
        "system/etc/libuwb-cal.conf" 0 0 644 "u:object_r:system_file:s0"
    ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" \
        "system/etc/pp_model.tflite" 0 0 644 "u:object_r:system_file:s0"
else
    LOG "\033[0;33m! 아무 작업도 하지 않음\033[0m"
fi
