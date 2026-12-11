if [ -d "$APKTOOL_DIR/system/framework/framework.jar/smali_classes3" ]; then
    for FILE in \
        'android/media/AudioManager.smali' \
        'android/media/IAudioService$Stub.smali' \
        'android/os/BatteryStats.smali' \
        'android/os/UserManager.smali' \
        'android/os/Parcel.smali' \
        'android/os/MessageQueue.smali'
    do
        SRC_FILE="$APKTOOL_DIR/system/framework/framework.jar/smali_classes3/$FILE"
        DEST_FILE="$APKTOOL_DIR/system/framework/framework.jar/smali_classes7/$FILE"

        [ -f "$SRC_FILE" ] || continue

        mkdir -p "$(dirname "$DEST_FILE")"
        mv -f "$SRC_FILE" "$DEST_FILE"
    done
fi
