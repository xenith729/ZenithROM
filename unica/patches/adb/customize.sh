# 디버그 빌드에서만 활성화
if ! $DEBUG; then
    LOG "\033[0;33m! 디버그 빌드가 아닙니다. 건너 뜁니다\033[0m"
    return 0
fi

# 부팅 중 adbd 시작
# https://android.googlesource.com/platform/packages/modules/adb/+/refs/heads/main/docs/dev/how_adbd_starts.md
SET_PROP_IF_DIFF "product" "persist.sys.usb.config" "$(GET_PROP "product" "persist.sys.usb.config"),adb"
SET_PROP_IF_DIFF "odm" "persist.sys.usb.config" "$(GET_PROP "odm" "persist.sys.usb.config"),adb"
SET_PROP_IF_DIFF "odm_dlkm" "persist.sys.usb.config" "$(GET_PROP "odm_dlkm" "persist.sys.usb.config"),adb"
SET_PROP_IF_DIFF "system_dlkm" "persist.sys.usb.config" "$(GET_PROP "system_dlkm" "persist.sys.usb.config"),adb"
SET_PROP_IF_DIFF "vendor" "persist.sys.usb.config" "$(GET_PROP "vendor" "persist.sys.usb.config"),adb"
SET_PROP_IF_DIFF "vendor_dlkm" "persist.sys.usb.config" "$(GET_PROP "vendor_dlkm" "persist.sys.usb.config"),adb"

# adb 인증 비활성화
# https://android.googlesource.com/platform/packages/modules/adb/+/refs/tags/android-15.0.0_r1/daemon/main.cpp#213
SET_PROP_IF_DIFF "system" "ro.adb.secure" "0"
SET_PROP_IF_DIFF "vendor" "ro.adb.secure" "0"

# klogd daemon 활성화
# https://android.googlesource.com/platform/system/logging/+/refs/tags/android-16.0.0_r2/logd/main.cpp#214
SET_PROP "system" "ro.logd.kernel" "true"

# 로그에서 삼성 프로세스를 필터링하지 않음
SET_PROP_IF_DIFF "system" "persist.log.semlevel" "0xFFFFFFFF"

if [ -f "$WORK_DIR/system/system/etc/init/hw/init.usb.rc" ]; then
    if ! grep -q "persist.vendor.radio.port_index" "$WORK_DIR/system/system/etc/init/hw/init.usb.rc"; then
        {
            echo ""
            echo "on property:persist.vendor.radio.port_index=\"\""
            echo "    setprop sys.usb.config adb"
        } >> "$WORK_DIR/system/system/etc/init/hw/init.usb.rc"
    fi
fi

# vold 실패 로그 활성화
VOLD_RC="$WORK_DIR/system/system/etc/init/vold.rc"
if [ -f "$VOLD_RC" ]; then
    sed -i "/reboot_on_failure[[:space:]][[:space:]]*reboot,vold-failed/d" "$VOLD_RC"

    if ! grep -q "stdio_to_kmsg" "$VOLD_RC"; then
        sed -i "0,/^[[:space:]]*class core$/s//&\n    stdio_to_kmsg/" "$VOLD_RC"
    fi

    VOLD_DUMP="$WORK_DIR/system/system/bin/vold-dump.sh"
    if [ ! -f "$VOLD_DUMP" ]; then
        cat > "$VOLD_DUMP" << 'VOLD_EOF'
#!/system/bin/sh
COUNT=0
[ -f /cache/vold-dump.count ] && COUNT=$(cat /cache/vold-dump.count)
COUNT=$((COUNT + 1))
echo "$COUNT" > /cache/vold-dump.count
{
    echo "===== vold stopped #$COUNT ====="
    /system/bin/logcat -b all -d -v threadtime
    echo "===== mounts ====="
    /system/bin/mount
    echo "===== dmesg ====="
    /system/bin/dmesg
} >> /cache/vold.log 2>&1
VOLD_EOF
        chmod 0755 "$VOLD_DUMP"
    fi

    if ! grep -q "init.svc.vold=stopped" "$VOLD_RC"; then
        printf '\n%s\n%s\n' \
            "on property:init.svc.vold=stopped" \
            "    exec - root root -- /system/bin/sh /system/bin/vold-dump.sh" >> "$VOLD_RC"
    fi
fi
