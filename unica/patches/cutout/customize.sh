if [ "$TARGET_CAMERA_CUTOUT_TYPE" = "right" ]; then
    LOG_STEP_IN "- 우측 카메라 컷아웃 지원 추가 중..."
    DECODE_APK "system" "system/priv-app/BiometricSetting/BiometricSetting.apk"
    DECODE_APK "system" "system/priv-app/SamsungCamera/SamsungCamera.apk"
    DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk"
    LOG "/system/priv-app/BiometricSetting/BiometricSetting.apk에 우측 카메라 컷아웃 애셋 추가 중..."
    cp -a "$MODPATH/assets/"* "$APKTOOL_DIR/system/priv-app/BiometricSetting/BiometricSetting.apk/assets/"
    LOG "/system/priv-app/SamsungCamera/SamsungCamera.apk에 우측 카메라 컷아웃 애셋 추가 중..."
    if [[ "$TARGET_CODENAME" == "beyond2lte" ]]; then
        cp -a "$MODPATH/camera/lottie_camera_punchcut_timer_b2.json" "$APKTOOL_DIR/system/priv-app/SamsungCamera/SamsungCamera.apk/res/raw/lottie_camera_punchcut_timer_b0.json"
        cp -a "$MODPATH/camera/face_unlocking_cutout_ic_b2.json" "$APKTOOL_DIR/system/priv-app/SamsungCamera/SamsungCamera.apk/res/raw/face_unlocking_cutout_ic_b0.json"
    elif [[ "$TARGET_CODENAME" == "beyondx" ]]; then
        cp -a "$MODPATH/camera/lottie_camera_punchcut_timer_bx.json" "$APKTOOL_DIR/system/priv-app/SamsungCamera/SamsungCamera.apk/res/raw/lottie_camera_punchcut_timer_b0.json"
        cp -a "$MODPATH/camera/face_unlocking_cutout_ic_bx.json" "$APKTOOL_DIR/system/priv-app/SamsungCamera/SamsungCamera.apk/res/raw/face_unlocking_cutout_ic_b0.json"
    fi
    LOG "/system_ext/priv-app/SystemUI/SystemUI.apk에 우측 카메라 컷아웃 애셋 추가 중..."
    cp -a "$MODPATH/assets/"* "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/assets/"
    APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" "$MODPATH/SystemUI.apk/0001-Add-back-right-cutout-support.patch"
    APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" "$MODPATH/SystemUI.apk/0002-Fix-keyguard-status-bar-right-cutout.patch"
    LOG_STEP_OUT
else
    LOG "\033[0;33m! 아무 작업도 하지 않음\033[0m"
fi
