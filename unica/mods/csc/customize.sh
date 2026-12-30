# 전원 끌 때 잠금 기능 활성화
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/globalactions/util/SystemPropertiesWrapper.smali" "return" \
    'isBrazilianCountryISO()Z' 'true'
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali_classes2/com/android/systemui/bixby2/controller/DeviceController.smali" "return" \
    'isSupportPowerOffLock()Z' 'true'

# CSC 모델 수정
TARGET_MODEL="$(GET_PROP "vendor" "ro.product.vendor.model")"
TARGET_MODEL_SHORT="${TARGET_MODEL//-/}"
TARGET_MODEL_SHORT="${TARGET_MODEL_SHORT%N}"
find "$WORK_DIR/optics" -type f -name "omc.info" -exec sed -i "s/SM-S926N/$TARGET_MODEL/g" {} +
find "$WORK_DIR/prism" -type f -name "SW_Configuration.xml" -exec sed -i "s/SM-S926N/$TARGET_MODEL/g" {} +
find "$WORK_DIR/prism" -type f -name "SW_Configuration.xml" -exec sed -i "s/SMS926/$TARGET_MODEL_SHORT/g" {} +
find "$WORK_DIR/prism" -type f -name "regulatory_info_kor.txt" -exec sed -i "s/SM-S926N/$TARGET_MODEL/g" {} +

unset TARGET_MODEL
