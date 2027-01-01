# 스크린샷 수정
LOG_STEP_IN "스크린샷 수정 중..."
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
LOG_STEP_OUT

LOG_STEP_OUT "- 빅스비 키를 음성 어시스턴트 호출에 매핑 중..."
sed -i "s/WINK/VOICE_ASSIST/g" "$WORK_DIR/system/system/usr/keylayout/Generic_internal.kl"
LOG_STEP_OUT
