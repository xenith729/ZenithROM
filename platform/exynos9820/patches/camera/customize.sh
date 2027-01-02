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

# 야간 모드 블롭 업데이트
LOG_STEP_IN "- 야간 모드 블롭 업데이트 중..."
DELETE_FROM_WORK_DIR "vendor" "saiv/swisp_1.0"
ADD_TO_WORK_DIR "r9sxxx" "vendor" "saiv/swisp_1.0"
ADD_TO_WORK_DIR "r9sxxx" "system" "system/lib64/libSwIsp_core.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "r9sxxx" "system" "system/lib64/libSwIsp_wrapper_v1.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
LOG_STEP_OUT

# 싱글테이크 블롭 업데이트
LOG_STEP_IN "- 싱글테이크 블롭 업데이트 중..."
DELETE_FROM_WORK_DIR "vendor" "etc/singletake"
ADD_TO_WORK_DIR "r9sxxx" "vendor" "etc/singletake"
ADD_TO_WORK_DIR "r9sxxx" "system" "system/cameradata/singletake/service-feature.xml" 0 0 644 "u:object_r:system_file:s0"
LOG_STEP_OUT

# SamsungCamera.apk에서 프로 모드 망원 크래시 패치
LOG "- /system/priv-app/SamsungCamera/SamsungCamera.apk에서 프로 모드 망원 크래시 패치 중..."
SMALI_PATCH "system" "system/priv-app/SamsungCamera/SamsungCamera.apk" \
    "smali_classes4/ge/d.smali" "replace" \
    "a(Ll9/q2;Ll9/q2;Z)Landroid/util/Range;" \
    "if-nez p0, :cond_0" "goto :cond_0"

# 초광각 크래시 패치
LOG "- /vendor/lib/libexynoscamera3.so에서 초광각 크래시 패치 중..."
HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
    "d6e90401dde912420b9f40f6" \
    "ddf82490ddf878a00b9c4ae0"
if [ "$TARGET_CODENAME" = "beyondx" ]; then
    HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
        "d8f80430cdf800b0cde90320cde90541cde9017c05204946c14a7a44d0f080ecb0691199d8f80430dde90f42ddf878a00b9f40f6314ccdf800b0cde903100998cdf820a0cde9017c05924946cde906040520b44a7a44d0f064ecd8f80430d6e907ec726a0cac0b9fcdf800b013cc03940b9c089240f63642cde904e14946cde906c0cde901720520a74addf824907a44d0f046ec" \
        "d5f8223045f25950c5f6567083422dd1b5f82630312b29d149f6a40cc0f21b0cfc446b68022b02d1cce900121ee0042b1cd141f20023994218d140f680539a4214d1dce9001219b940f6c07140f6d03241f20023d6f8d000984208bfc6f8d010d6f8d400984208bfc6f8d4102868036d2846184740f63642cde904e14946cde906c0cde901720520a74addf824907a44d0f046ec"
    HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
        "dcebd6e9041200242868036d28469847b169b9f1000f18bf" \
        "dcebd6e904120024fff747ff00bf00bfb169b9f1000f18bf"
    HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
        "dde94423d6e902010df1080ccde9008b0893d3238ce8380005ab07c3dde9202104204ff0ff3381f008e9" \
        "d6e90201042c10d108430ed1199808214ff0ff33009306f1080206f10c0355f057fc00bf00bf00bf00bf"
elif [ "$TARGET_CODENAME" = "beyond2lte" ]; then
    HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
        "d8f80430cdf800b0cde90320cde90541cde9017c05204946c14a7a44c8f034efb0691199d8f80430dde90f42ddf878a00b9f40f6314ccdf800b0cde903100998cdf820a0cde9017c05924946cde906040520b44a7a44c8f018efd8f80430d6e907ec726a0cac0b9fcdf800b013cc03940b9c0892" \
        "d5f8223045f25950c5f6567083422dd1b5f82630312b29d141f29c5cc0f21b0cfc446b68022b02d1cce900121ee0042b1cd141f20023994218d140f680539a4214d1dce9001219b940f6c07140f6d03241f20023d6f8d000984208bfc6f8d010d6f8d400984208bfc6f8d4102868036d28461847"
    HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
        "90eed6e9041200242868036d28469847b169b9f1000f18bf" \
        "90eed6e904120024fff747ff00bf00bfb169b9f1000f18bf"
    HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
        "dde94423d6e902010df1080ccde9008b0893d3238ce8380005ab07c3dde9202104204ff0ff337af0b4ed" \
        "d6e90201042c10d108430ed1199808214ff0ff33009306f1080206f10c0351f04dfd00bf00bf00bf00bf"
elif [ "$TARGET_CODENAME" = "beyond1lte" ]; then
    HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
        "d8f80430cdf800b0cde90320cde90541cde9017c05205146bc4a7a44c4f098ea1e9fd8f80430b069dde90f42119940f28a5ccdf800b008970b9fcde90310cde90529079405205146cde9017cb04a7a44c4f07eead8f80430d6e907ec726a0cac0b9fcdf800b013cc03940b9c089240f28f52cde9" \
        "d5f8223045f25950c5f6567083422dd1b5f82630312b29d14af6544cc0f21a0cfc446b68022b02d1cce900121ee0042b1cd141f20023994218d140f680539a4214d1dce9001219b940f6c07140f6d03241f20023d6f8d000984208bfc6f8d010d6f8d400984208bfc6f8d4102868036d28461847"
    HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
        "fce9d6e9041200242868036d28469847b169b9f1000f18bf" \
        "fce9d6e904120024fff74eff00bf00bfb169b9f1000f18bf"
    HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
        "dde94423d6e902010df1080ccde9008b0893d3238ce8380005ab07c3dde9202104204ff0ff337af064ed" \
        "d6e90201042c0cd108430ad1199808214ff0ff33009306f1080206f10c0351f051fd00bf00bf00bf00bf"
elif [ "$TARGET_CODENAME" = "beyond0lte" ]; then
    HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
        "d8f80430cdf800b0cde90320cde90541cde9017c05204946c14a7a44c3f094edb0691199d8f80430dde90f42ddf878a00b9f40f6314ccdf800b0cde903100998cdf820a0cde9017c05924946cde906040520b44a7a44c3f078edd8f80430d6e907ec726a0cac0b9fcdf800b013cc03940b9c089240f63642cde904e14946cde906c0cde901720520a74addf824907a44c3f05aed" \
        "d5f8223045f25950c5f6567083422dd1b5f82630312b29d149f6743cc0f21a0cfc446b68022b02d1cce900121ee0042b1cd141f20023994218d140f680539a4214d1dce9001219b940f6c07140f6d03241f20023d6f8d000984208bfc6f8d010d6f8d400984208bfc6f8d4102868036d2846184740f63642cde904e14946cde906c0cde901720520a74addf824907a44c3f05aed"
    HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
        "f0ecd6e9041200242868036d28469847b169b9f1000f18bf" \
        "f0ecd6e904120024fff747ff00bf00bfb169b9f1000f18bf"
    HEX_PATCH "$WORK_DIR/vendor/lib/libexynoscamera3.so" \
        "dde94423d6e902010df1080ccde9008b0893d3238ce8380005ab07c3dde9202104204ff0ff3375f0d8eb" \
        "d6e90201042c10d108430ed1199808214ff0ff33009306f1080206f10c034ff0cdfb00bf00bf00bf00bf"
fi

# libstagefright.so 패치
LOG "- /system/lib64/libstagefright.so 패치 중..."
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
