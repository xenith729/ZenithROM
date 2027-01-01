# 전원 끌 때 잠금 기능 활성화
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/globalactions/util/SystemPropertiesWrapper.smali" "return" \
    'isBrazilianCountryISO()Z' 'true'
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali_classes2/com/android/systemui/bixby2/controller/DeviceController.smali" "return" \
    'isSupportPowerOffLock()Z' 'true'

# CSC 구성 수정
LOG_STEP_IN "CSC 구성 수정 중..."
TARGET_MODEL="$(GET_PROP "vendor" "ro.product.vendor.model")"
sed -i "s/SAOMC_SM-S926N/SAOMC_${TARGET_MODEL}/g" "$WORK_DIR/prism/etc/SW_Configuration.xml"
sed -i '/<Packages>/,/<\/Packages>/d' "$WORK_DIR/prism/etc/SW_Configuration.xml"
find "$WORK_DIR/prism/etc/carriers" -type f -name "regulatory_info_kor.txt" -exec sed -i "s/SM-S926N/${TARGET_MODEL}/g" {} +
find "$WORK_DIR/prism/etc/carriers" -type f -name "regulatory_info_kor.txt" \
    -exec sed -i "s/SMS926/$(echo "${TARGET_MODEL//-/}" | sed 's/N$//')/g" {} +
find "$WORK_DIR/prism/etc/carriers" -type f -name "default_application_order.xml" ! -path "$WORK_DIR/prism/etc/carriers/single/KOO/*" \
    -exec cp -f "$WORK_DIR/prism/etc/carriers/single/KOO/default_application_order.xml" {} \;
find "$WORK_DIR/prism/etc/carriers" -type f -name "default_workspace.xml" ! -path "$WORK_DIR/prism/etc/carriers/single/KOO/*" \
    -exec cp -f "$WORK_DIR/prism/etc/carriers/single/KOO/default_workspace.xml" {} \;
find "$WORK_DIR/prism/etc/carriers" -type d -name "icon" -prune -exec rm -rf {} +
find "$WORK_DIR/optics/configs/carriers" -type f -name "omc.info" -exec sed -i "s/SAOMC_SM-S926N/SAOMC_${TARGET_MODEL}/g" {} +
LOG_STEP_OUT

unset TARGET_MODEL
