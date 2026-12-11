# 설정에서 배터리 상세 정보 표시
LOG_STEP_IN "- SecSettings.apk에서 BSOH 활성화 중..."
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS" "TRUE"

DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"

FTP="
system/priv-app/SecSettings/SecSettings.apk/smali_classes5/com/samsung/android/settings/deviceinfo/batteryinfo/BatteryRegulatoryPreferenceController.smali
system/priv-app/SecSettings/SecSettings.apk/smali_classes5/com/samsung/android/settings/deviceinfo/batteryinfo/SecBatteryFirstUseDatePreferenceController.smali
system/priv-app/SecSettings/SecSettings.apk/smali_classes5/com/samsung/android/settings/deviceinfo/batteryinfo/SecBatteryInfoFragment.smali
"
MODEL="$(GET_PROP "system" "ro.product.system.model")"

for f in $FTP; do
    sed -i "s/SM-A236B/$MODEL/g" "$APKTOOL_DIR/$f"
done

LOG_STEP_OUT

# 디바이스 순정 모델 번호 표시
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "smali_classes5/com/samsung/android/settings/deviceinfo/aboutphone/ModelNameGetter.smali" "replace" \
    'getModelName()Ljava/lang/String;' \
    'ro.product.model' \
    'ro.boot.em.model'

# FM 라디오 지역 제한 비활성화
if [[ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FMRADIO_CONFIG_CHIP_VENDOR")" != "0" ]]; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FMRADIO_CONFIG_AVOID_REGION" --delete

    SMALI_PATCH "system" "system/framework/samsungfmradiolib.jar" \
        "smali/com/samsung/frameworks/fmradio/FMRadioImpl.smali" "return" \
        'isRadioNotSupportedInRegion()Z' \
        'false'
fi

# Perfetto 추적 비활성화
if [ -f "$WORK_DIR/system/system/etc/init/perfetto.rc" ]; then
    sed -i \
        -e 's/^\([[:space:]]*\)setprop persist\.traced\.enable 1$/\1# setprop persist.traced.enable 1/g' \
        -e 's/^\([[:space:]]*\)start traced$/\1# start traced/g' \
        -e 's/^\([[:space:]]*\)start traced_relay$/\1# start traced_relay/g' \
        -e 's/^\([[:space:]]*\)start traced_probes$/\1# start traced_probes/g' \
        -e 's/^\([[:space:]]*\)wait_for_prop sys\.trace\.traced_started 1$/\1# wait_for_prop sys.trace.traced_started 1/g' \
        "$WORK_DIR/system/system/etc/init/perfetto.rc"
    SET_PROP_IF_DIFF "system" "persist.traced.enable" "0"
fi

# 로그 비활성화
if ! $DEBUG; then
    SET_PROP "system" "logcat.live" "disable"
    SET_PROP "system" "profiler.force_disable_err_rpt" "1"
    SET_PROP "system" "profiler.force_disable_ulog" "1"
    SET_PROP "system" "ro.kernel.checkjni" "0"
    SET_PROP "system" "ro.kernel.android.checkjni" "0"
    SET_PROP "system" "persist.android.strictmode" "0"
fi

# ROM 프롭 지정
VALUE="$(GET_PROP "$WORK_DIR/system/system/build.prop" "ro.build.display.id")"
SET_PROP "system" "ro.build.display.id" "ZenithROM $ROM_VERSION for $TARGET_CODENAME ($VALUE)"
SET_PROP "product" "ro.build.display.id" "ZenithROM $ROM_VERSION for $TARGET_CODENAME ($VALUE)"
SET_PROP "system" "ro.zenith.version" "$ROM_VERSION"
EVAL "echo \"ro.zenith.version u:object_r:build_prop:s0 exact string\" >> \"$WORK_DIR/system/system/etc/selinux/plat_property_contexts\""
SET_PROP "system" "ro.zenith.device" "$TARGET_CODENAME"
EVAL "echo \"ro.zenith.device u:object_r:build_prop:s0 exact string\" >> \"$WORK_DIR/system/system/etc/selinux/plat_property_contexts\""

# build.prop 트윅
SET_PROP_IF_DIFF "vendor" "persist.sys.fuse.passthrough.enable" "true"
SET_PROP_IF_DIFF "vendor" "ro.apex.updatable" "true"
SET_PROP_IF_DIFF "vendor" "ro.apk_verity.mode" "2"
SET_PROP_IF_DIFF "vendor" "ro.incremental.enable" "yes"
SET_PROP_IF_DIFF "system" "persist.device_config.activity_manager_native_boot.use_freezer" "true"
SET_PROP_IF_DIFF "system" "persist.device_config.runtime_native_boot.iorap_perfetto_enable" "true"
SET_PROP_IF_DIFF "system" "persist.sys.fuse.passthrough.enable" "true"
SET_PROP_IF_DIFF "system" "persist.sys.shutdown.mode" "hibernate"
SET_PROP_IF_DIFF "system" "ro.config.hw_quickpoweron" "true"

# 워터마크 제거
IMG_GEN_APPS="
system/app/SketchBook/SketchBook.apk
system/priv-app/DressRoom/DressRoom.apk
system/priv-app/PhotoEditor_AIFull/PhotoEditor_AIFull.apk
system/priv-app/SpriteWallpaper/SpriteWallpaper.apk
"

for APP in $IMG_GEN_APPS
do
    DECODE_APK "system" "$APP"
    
    LOG "- $APP에서 워터마크 제거 중..."
    
    find "$APKTOOL_DIR/$APP" -name "strings.xml" -exec perl -CSD -0777 -pi -e \
    's{(<string\b[^>]*name="[^"]*watermark_text[^"]*"[^>]*>)[^<]*(</string>)}{$1.chr(0xA0).$2}gse' {} +

    find "$APKTOOL_DIR/$APP" -name "*watermark*.xml" \
    -exec sh -c 'cat > "$1" << "EOF"
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:height="0.1px"
    android:width="0.1px"
    android:viewportWidth="0.1"
    android:viewportHeight="0.1">
    <path
        android:fillColor="#00000000"
        android:pathData="M0,0h1v1h-1z" />
</vector>
EOF' _ {} \;
done

unset IMG_GEN_APPS
