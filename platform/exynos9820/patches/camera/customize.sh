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

# SamsungCamera.apk에서 초광각 멀티프레임 촬영 시 YUV 버퍼 크기 불일치 수정 (4032x3024 -> 4608x3456)
LOG_STEP_IN "- /system/priv-app/SamsungCamera/SamsungCamera.apk에서 초광각 YUV 스트림 크기 패치 중..."
SMALI_PATCH "system" "system/priv-app/SamsungCamera/SamsungCamera.apk" \
    "smali_classes2/com/samsung/android/camera/core2/maker/PhotoMakerBase.smali" "replace" \
    "prepareFirstPicStreamConfig(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V" \
    "new-instance v0, Lcom/samsung/android/camera/core2/container/PictureStreamInfo;" \
"    iget-object v1, p1, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->a:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    const/16 v2, 0xfc0

    if-ne v1, v2, :cond_zenith_u

    iget-object v1, p1, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->a:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    const/16 v2, 0xbd0

    if-ne v1, v2, :cond_zenith_u

    new-instance v1, Landroid/util/Size;

    const/16 v2, 0x1200

    const/16 v0, 0xd80

    invoke-direct {v1, v2, v0}, Landroid/util/Size;-><init>(II)V

    new-instance v0, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    iget-object v2, p1, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->b:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;-><init>(Landroid/util/Size;Ljava/lang/String;)V

    move-object p1, v0

    :cond_zenith_u

    new-instance v0, Lcom/samsung/android/camera/core2/container/PictureStreamInfo;"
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
