# 카메라 라이브러리 제거
LOG_STEP_IN "- 카메라 라이브러리 제거 중..."
DELETE_FROM_WORK_DIR "system" "system/lib64/libenn_wrapper_system.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libpic_best.arcsoft.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libarcsoft_dualcam_portraitlighting.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libdualcam_refocus_gallery_54.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libdualcam_refocus_gallery_48.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libhybrid_high_dynamic_range.arcsoft.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libae_bracket_hdr.arcsoft.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libface_recognition.arcsoft.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libDualCamBokehCapture.camera.samsung.so"
LOG_STEP_OUT

# 순정 카메라 라이브러리 추가
LOG_STEP_IN "- 순정 카메라 라이브러리 추가 중..."
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libPortraitDistortionCorrectionCali.arcsoft.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libMultiFrameProcessing10.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libMultiFrameProcessing20.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libMultiFrameProcessing20Day.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libMultiFrameProcessing30.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libMultiFrameProcessing30Tuning.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/vendor.samsung_slsi.hardware.iva@1.0.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/vendor.samsung_slsi.hardware.MultiFrameProcessing20@1.0.so" 0 0 644 "u:object_r:system_lib_file:s0"
LOG_STEP_OUT

# Polarr 라이브러리 추가
LOG_STEP_IN "- Polarr 라이브러리 추가 중..."
ADD_TO_WORK_DIR "a26xxx" "system" "system/etc/public.libraries-polarr.txt" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "a26xxx" "system" "system/lib64/libBestComposition.polarr.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "a26xxx" "system" "system/lib64/libFeature.polarr.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "a26xxx" "system" "system/lib64/libTracking.polarr.so" 0 0 644 "u:object_r:system_lib_file:s0"
LOG_STEP_OUT

# HDR 라이브러리 추가
LOG_STEP_IN "- HDR 라이브러리 추가 중..."
ADD_TO_WORK_DIR "r9sxxx" "system" "system/lib64/libhigh_dynamic_range.arcsoft.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "r9sxxx" "system" "system/lib64/liblow_light_hdr.arcsoft.so" 0 0 644 "u:object_r:system_lib_file:s0"
EVAL "echo \"libhigh_dynamic_range.arcsoft.so\" >> \"$WORK_DIR/system/system/etc/public.libraries-arcsoft.txt\""
EVAL "echo \"liblow_light_hdr.arcsoft.so\" >> \"$WORK_DIR/system/system/etc/public.libraries-arcsoft.txt\""
sed -i '/SEC_FLOATING_FEATURE_CAMERA_CONFIG_VENDOR_LIB_INFO/s/llhdr\.mpi\.v1/llhdr.arcsoft.v1/g' "$WORK_DIR/system/system/etc/floating_feature.xml"
LOG_STEP_OUT

# 이미지 클리퍼 라이브러리 추가
LOG_STEP_IN "- 이미지 클리퍼 라이브러리 추가 중..."
ADD_TO_WORK_DIR "r9sxxx" "system" "system/lib64/libobjectcapture.arcsoft.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "r9sxxx" "system" "system/lib64/libobjectcapture_jni.arcsoft.so" 0 0 644 "u:object_r:system_lib_file:s0"
LOG_STEP_OUT

# 야간 모드 수정
LOG_STEP_IN "- 야간 모드 수정 중..."
DELETE_FROM_WORK_DIR "vendor" "saiv/swisp_1.0"
ADD_TO_WORK_DIR "r9sxxx" "vendor" "saiv/swisp_1.0"
ADD_TO_WORK_DIR "r9sxxx" "system" "system/lib64/libSwIsp_core.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "r9sxxx" "system" "system/lib64/libSwIsp_wrapper_v1.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
LOG_STEP_OUT

# SamsungCamera.apk에서 프로 모드 망원 크래시 패치
LOG_STEP_IN "- /system/priv-app/SamsungCamera/SamsungCamera.apk에서 프로 모드 망원 크래시 패치 중..."
SMALI_PATCH "system" "system/priv-app/SamsungCamera/SamsungCamera.apk" \
    "smali_classes4/ge/d.smali" "replace" \
    "a(Ll9/q2;Ll9/q2;Z)Landroid/util/Range;" \
    "if-nez p0, :cond_0" "goto :cond_0"
LOG_STEP_OUT

# libstagefright.so 패치
LOG_STEP_IN "- /system/lib64/libstagefright.so 패치 중..."
# Video SVC 패치
HEX_PATCH "$WORK_DIR/system/system/lib64/libstagefright.so" \
    "35f7059400020034" "35f7059410000014"
# HDR10+ 촬영 패치
HEX_PATCH "$WORK_DIR/system/system/lib64/libstagefright.so" \
    "a2035eb8e30340b9e00313aa21008052a6e40594" "02008252e30340b9e00313aa21008052a6e40594"
HEX_PATCH "$WORK_DIR/system/system/lib64/libstagefright.so" \
    "a8035eb8e90340b9a8273e29" "08008252e90340b9a8273e29"
# 동영상 모드 크래시 패치
HEX_PATCH "$WORK_DIR/system/system/lib64/libstagefright.so" \
    "3f2303d5ff4305d1fd7b11a9fc9300f9" "e0031f2ac0035fd6fd7b11a9fc9300f9"
LOG_STEP_OUT

# 싱글테이크 블롭 업데이트
LOG_STEP_IN "- 싱글테이크 블롭 업데이트 중..."
DELETE_FROM_WORK_DIR "vendor" "etc/singletake"
ADD_TO_WORK_DIR "r9sxxx" "vendor" "etc/singletake"
ADD_TO_WORK_DIR "r9sxxx" "system" "system/cameradata/singletake/service-feature.xml" 0 0 644 "u:object_r:system_file:s0"
LOG_STEP_OUT

# SamsungCamera.apk에 순정 컷아웃 지원 추가
LOG_STEP_IN "- system/priv-app/SamsungCamera/SamsungCamera.apk에 순정 컷아웃 지원 추가 중..."
DECODE_APK "system" "system/priv-app/SamsungCamera/SamsungCamera.apk"

if [[ "$TARGET_CODENAME" == "beyond2lte" ]]; then
   cp -a "$MODPATH/assets/lottie_camera_punchcut_timer_b2.json" "$APKTOOL_DIR/system/priv-app/SamsungCamera/SamsungCamera.apk/res/raw/lottie_camera_punchcut_timer_b0.json"
   cp -a "$MODPATH/assets/face_unlocking_cutout_ic_b2.json" "$APKTOOL_DIR/system/priv-app/SamsungCamera/SamsungCamera.apk/res/raw/face_unlocking_cutout_ic_b0.json"
fi

if [[ "$TARGET_CODENAME" == "beyondx" ]]; then
   cp -a "$MODPATH/assets/lottie_camera_punchcut_timer_bx.json" "$APKTOOL_DIR/system/priv-app/SamsungCamera/SamsungCamera.apk/res/raw/lottie_camera_punchcut_timer_b0.json"
   cp -a "$MODPATH/assets/face_unlocking_cutout_ic_bx.json" "$APKTOOL_DIR/system/priv-app/SamsungCamera/SamsungCamera.apk/res/raw/face_unlocking_cutout_ic_b0.json"
fi
LOG_STEP_OUT
