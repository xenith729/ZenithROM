LOG_STEP_IN "- 얼굴 인식 블롭 추가 중..."
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/bin/faced" 0 2000 755 "u:object_r:faced_exec:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/etc/init/faced.rc" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/etc/permissions/biofaceservice.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib/libFaceService.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib/libsecfr_engine.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib/libsecfr_model.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib/libteecl.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib/libteecl.teegris.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib/hw/face.default.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libsecfr_engine.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libsecfr_model.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libteecl.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libteecl.teegris.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/hw/face.default.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/priv-app/BioFaceService/BioFaceService.apk" 0 0 644 "u:object_r:system_file:s0"
LOG_STEP_OUT

EVAL "sed -i 's|</config>|\t<allowed-system-preload package=\"com.samsung.android.bio.face.service\"/>\n</config>|' \
    \"$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml\""
EVAL "cat >> \"$WORK_DIR/system/system/system_ext/etc/selinux/system_ext_sepolicy.cil\" <<'EOF'
    (allow system_app faced_service (service_manager (add find)))
EOF"

# ToF 카메라 활성화
if [ "$TARGET_CODENAME" = "beyondx" ]; then
    LOG "- /system/lib64/libsecfr_model.so에 ToF 카메라 활성화 패치 중..."
    HEX_PATCH "$WORK_DIR/system/system/lib64/libsecfr_model.so" \
        "a8020094" "00008052"
    HEX_PATCH "$WORK_DIR/system/system/lib64/libsecfr_model.so" \
        "9b020094" "00008052"
    HEX_PATCH "$WORK_DIR/system/system/lib64/libsecfr_model.so" \
        "6f020094" "00008052"
    HEX_PATCH "$WORK_DIR/system/system/lib64/libsecfr_model.so" \
        "63020094" "00008052"

    LOG "- /system/lib/libsecfr_model.so에 ToF 카메라 활성화 패치 중..."
    HEX_PATCH "$WORK_DIR/system/system/lib/libsecfr_model.so" \
        "00f08aeb40b1204601b0" "00f08aebe008204601b0"
    HEX_PATCH "$WORK_DIR/system/system/lib/libsecfr_model.so" \
        "00f07aeb0121002808bf" "00f07aeb0221002808bf"
    HEX_PATCH "$WORK_DIR/system/system/lib/libsecfr_model.so" \
        "00f0b4eb0121002808bf" "00f0b4eb0221002808bf"
    HEX_PATCH "$WORK_DIR/system/system/lib/libsecfr_model.so" \
        "00f0a8eb20b10120b0bd" "00f0a8eb06e00120b0bd"
fi
