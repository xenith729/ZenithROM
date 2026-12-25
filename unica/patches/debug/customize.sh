# shellcheck disable=SC2034
SKIPUNZIP=1

# 디버그 빌드에서만 활성화
if ! $DEBUG; then
    LOG "\033[0;33m! 디버그 빌드가 아닙니다. 건너 뜁니다\033[0m"; return 0
fi

# 캐시 파티션에 logcat 저장
ADD_TO_WORK_DIR "$MODPATH" "vendor" "etc/init/init.debug.rc" 0 0 644 "u:object_r:vendor_configs_file:s0"

PLAT_POLICY="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
if [ -f "$PLAT_POLICY" ] && ! grep -q "ZenithROM logcat_cache" "$PLAT_POLICY"; then
    {
        echo ""
        echo "; ZenithROM logcat_cache"
        echo "(allow shell cache_file (dir (search open read getattr write add_name remove_name)))"
        echo "(allow shell cache_file (file (open read write create getattr map ioctl unlink append)))"
    } >> "$PLAT_POLICY"
fi
unset PLAT_POLICY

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

# 항상 ADB 활성화
SET_PROP "system" "ro.secure" "0"
SET_PROP "system" "ro.debuggable" "1"
SET_PROP "system" "ro.force.debuggable" "1"
SET_PROP "odm" "persist.sys.usb.config" "mtp,adb"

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