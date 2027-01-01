if [ "$TARGET_HAS_BIXBY_KEY" = "true" ]; then
    LOG_STEP_IN "- 타겟 디바이스에서 Bixby 키 지원을 감지했습니다."
    DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"

    while IFS= read -r f; do
        f="${f//$MODPATH\/SecSettings.apk\//}"

        if [ ! -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f" ] || \
                [[ "$f" != *".xml" ]]; then
            LOG "- \"$f\"을 /system/system/priv-app/SecSettings.apk에 추가 중..."
            EVAL "mkdir -p \"$(dirname "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f")\""
            EVAL "cp -a \"$MODPATH/SecSettings.apk/${f//\$/\\$}\" \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/${f//\$/\\$}\""
        else
            LOG "- \"$f\"을 /system/system/priv-app/SecSettings.apk에 패치 중..."
            if [[ "$f" == *"res/values"* ]]; then
                PATCH_INST="/<\/resources>/i"
                CONTENT="$(sed -e "/?xml/d" -e "/resources>/d" "$MODPATH/SecSettings.apk/$f")"
            else
                PATCH_INST="$(head -n 1 "$MODPATH/SecSettings.apk/$f")"
                CONTENT="$(tail -n +2 "$MODPATH/SecSettings.apk/$f")"
            fi
            CONTENT="$(sed -e "s/\"/\\\\\"/g" -e "s/\\$/\\\\$/g" -e "s/ /\\\ /g" -e "s/\\\\n/\\\\\\\\\n/g" <<< "$CONTENT")"
            CONTENT="$(sed -E ':a;N;$!ba;s/\r{0,1}\n/\\n/g' <<< "$CONTENT")"
            EVAL "sed -i \"$PATCH_INST $CONTENT\" \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f\""
        fi
    done < <(find "$MODPATH/SecSettings.apk" -type f)

    # 기능 키 메뉴 제거
    sed -i \
        -e '/function_key_long_press/d' \
        -e '/tips_for_power_off/d' \
        -e '/SecInsetCategoryPreference/d' \
        -e '/short_press_dedicated_app/,/<\/SecSwitchPreferenceScreen>/{/<\/SecSwitchPreferenceScreen>/a\    </PreferenceCategory>' \
        -e '}' \
        "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/res/xml/sec_function_key_settings.xml"

    # Bixby 키 메뉴 추가
    LOG "- Bixby 키 메뉴 추가 중.."
    BIXBY_KEY_HELPER="Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;"
    FUNCTION_KEY_PATH="$(find "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" -type f \
        -path "*/functionkey/FunctionKeySettings.smali" -printf "%h" -quit)"
    for f in "$FUNCTION_KEY_PATH/FunctionKey"{AppGridView,ApplicationPreferenceController,DoublePress,SettingsProvider,Utils}*.smali; do
        sed -E \
            -e "s#/FunctionKey(AppGridView|ApplicationPreferenceController|DoublePress|SettingsProvider|Utils)#/BixbyKey\1#g" \
            -e "/^\.super|<init>\(\)V/s#/FunctionKeyItemSettings;#/BixbyKeyItemSettings;#" \
            -e "s#\"function_key_config_#\"bixby_key_config_#" \
            -e "s#\"(lcd_curtain|pwrkey_owner_status)\"#\"bixby_key_\1_unused\"#" \
            -e "/ContentProviderClient;->call\(/s#invoke-virtual#invoke-static#" \
            -e "s#(Landroid/content/ContentProviderClient;)->call\(#$BIXBY_KEY_HELPER->call(\1#" \
            -e "s#Landroid/provider/Settings.Global;->getInt\(#$BIXBY_KEY_HELPER->getInt(#" \
            -e "s#[^ ]+/UsefulfeatureUtils;->migrationFunctionKeyDB\(#$BIXBY_KEY_HELPER->setDefault(#" \
            -e "s#[^ ]+/UsefulfeatureUtils;->setSideKeyCustomizationInfo\(#$BIXBY_KEY_HELPER->syncKeyInfo(#" \
            "$f" > "${f/FunctionKey/BixbyKey}"
    done

    # 설정 앱이 유효하지 않으면 중단
    for f in "call" "getInt" "setDefault" "syncKeyInfo"; do
        if ! grep -q "BixbyKeyHelper;->$f(" "$FUNCTION_KEY_PATH/BixbyKey"*.smali; then
            ABORT "소스 앱에 존재하지 않습니다: BixbyKeyHelper.$f"
        fi
    done
    while IFS= read -r f; do
        if ! grep -q -s -F " ${f#*;->}" \
                "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/"smali*"/$(cut -d ";" -f 1 <<< "${f#L}").smali"; then
            ABORT "소스 앱에 존재하지 않습니다: $f"
        fi
    done < <(grep -E -h -o "L(androidx|com/(samsung/)?android/settings(lib)?)/[^ ;]+;->[^ ]+" \
        "$FUNCTION_KEY_PATH/BixbyKey"{Helper,ItemSettings,ShortPress}*.smali | sort -u)

    sed -i "s/WINK/VOICE_ASSIST/g" "$WORK_DIR/system/system/usr/keylayout/Generic_internal.kl"

    unset BIXBY_KEY_HELPER FUNCTION_KEY_PATH PATCH_INST CONTENT
    LOG_STEP_OUT
else
    LOG "\033[0;33m! 아무 작업도 하지 않음\033[0m"
fi