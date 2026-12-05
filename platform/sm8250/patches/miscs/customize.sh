# 암호화
LOG "- 암호화 비활성화 중..."
sed -i -E 's/^([^#].*?)fileencryption=[^,]*(.*)$/# &\n\1encryptable\2/' "$WORK_DIR/vendor/etc/fstab.qcom"
sed -i -E 's/^([^#].*?)forceencrypt=[^,]*(.*)$/# &\n\1encryptable\2/' "$WORK_DIR/vendor/etc/fstab.qcom"

# FBE
LOG "- /vendor/etc/fstab.qcom 패치 중..."
EVAL "sed -i \"/[[:space:]]\/data[[:space:]]/ s|fileencryption=ice|fileencryption=aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized,fscompress,keydirectory=/metadata/vold/metadata_encryption,sysfs_path=/sys/devices/platform/soc/1d84000.ufshc|g\" \"$WORK_DIR/vendor/etc/fstab.qcom\""
EVAL "sed -i \"/Samsung ODE/,+2d\" \"$WORK_DIR/vendor/etc/fstab.qcom\""

# FCM
LOG "- /vendor/etc/vintf/manifest.xml 패치 중..."
EVAL "sed -i \"s/type=\\\"device\\\" target-level=\\\"4\\\">/type=\\\"device\\\" target-level=\\\"5\\\">/\" \"$WORK_DIR/vendor/etc/vintf/manifest.xml\""
EVAL "sed -i '/<hal format=\"hidl\">.*/{:a;N;/<\/hal>/!ba;/android.hardware.configstore/d}' \"$WORK_DIR/vendor/etc/vintf/manifest.xml\""
EVAL "sed -i \"/^<\/manifest>\\\$/i\\\\    <kernel target-level=\\\"5\\\"\/>\" \"$WORK_DIR/vendor/etc/vintf/manifest.xml\""

DELETE_FROM_WORK_DIR "vendor" "bin/hw/android.hardware.configstore@1.1-service"
DELETE_FROM_WORK_DIR "vendor" "etc/init/android.hardware.configstore@1.1-service.rc"
DELETE_FROM_WORK_DIR "vendor" "etc/seccomp_policy/configstore@1.1.policy"

# Screen Lock
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/locksettings/LockSettingsService.smali" "return" \
    'isEnablePrevCredential()Z' \
    'false'

# 프롭
LOG "- \"ro.netflix.bsp_rev\" 프롭을 \"Q8250-19134-1\"으로 /system/system/build.prop에 추가 중..."
EVAL "sed -i \"/ro.smps.gain.spk/i ro.netflix.bsp_rev=Q8250-19134-1\" \"$WORK_DIR/system/system/build.prop\""

# Voip
HEX_PATCH "$WORK_DIR/system/system/bin/audioserver" \
    "08f0a752880300b90d000014" \
    "08f0a7521f2003d50d000014"

# Codec2
EVAL "uniq \"$WORK_DIR/system/system/build.prop\" \"$WORK_DIR/system/system/tmp\" && mv -f \"$WORK_DIR/system/system/tmp\" \"$WORK_DIR/system/system/build.prop\""
LOG "- /system/system/build.prop에서 \"debug.codec2.stop_hal_before_surface\" 프롭에 대한 값을 \"1\"으로 추가하는 중..."
EVAL "sed -i \"/spatializer_enabled=true/a debug.codec2.stop_hal_before_surface=1\" \"$WORK_DIR/system/system/build.prop\""
EVAL "sed -i \"/stop_hal_before_surface/i ro.audio.spatializer_enabled=true\" \"$WORK_DIR/system/system/build.prop\""
EVAL "sed -i \"/PRODUCT_SYSTEM_DEFAULT_PROPERTIES/a ####################################\" \"$WORK_DIR/system/system/build.prop\""