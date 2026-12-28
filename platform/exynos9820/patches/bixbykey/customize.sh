LOG "- 키 코드 703을 VOICE_ASSIST에 매핑 중..."
sed -i "s/WINK/VOICE_ASSIST/g" "$WORK_DIR/system/system/usr/keylayout/Generic_internal.kl"
