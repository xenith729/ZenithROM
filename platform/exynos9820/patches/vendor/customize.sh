# Vendor HAL 업데이트
LOG_STEP_IN "- Vendor HAL 업데이트 중..."
DELETE_FROM_WORK_DIR "vendor" "bin/hw/vendor.samsung.hardware.vibrator@2.2-service"
DELETE_FROM_WORK_DIR "vendor" "bin/hw/vendor.samsung.hardware.sysinput@1.2-service"
DELETE_FROM_WORK_DIR "vendor" "bin/hw/vendor.samsung.hardware.snap@1.2-service"
DELETE_FROM_WORK_DIR "vendor" "etc/audio_policy_configuration_sec.xml"
DELETE_FROM_WORK_DIR "vendor" "etc/init/vendor.samsung.hardware.sysinput@1.2-service.rc"
DELETE_FROM_WORK_DIR "vendor" "etc/init/vendor.samsung.hardware.vibrator@2.2-service.rc"
DELETE_FROM_WORK_DIR "vendor" "lib/hw/android.hardware.graphics.mapper@2.0-impl.so"
DELETE_FROM_WORK_DIR "vendor" "lib/hw/vendor.samsung.hardware.snap@1.2-impl.so"
DELETE_FROM_WORK_DIR "vendor" "lib/vendor.samsung.hardware.snap@1.0.so"
DELETE_FROM_WORK_DIR "vendor" "lib/vendor.samsung.hardware.snap@1.1.so"
DELETE_FROM_WORK_DIR "vendor" "lib/vendor.samsung.hardware.snap@1.2.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/vendor.samsung.hardware.snap@1.0.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/vendor.samsung.hardware.snap@1.1.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/vendor.samsung.hardware.snap@1.2.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/vendor.samsung.hardware.vibrator@2.0.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/vendor.samsung.hardware.vibrator@2.1.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/vendor.samsung.hardware.vibrator@2.2.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/hw/android.hardware.graphics.mapper@2.0-impl.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/hw/vendor.samsung.hardware.snap@1.2-impl.so"
LOG_STEP_OUT

# Light HAL 업데이트
LOG_STEP_IN "- Light HAL 업데이트 중..."
ADD_TO_WORK_DIR "r9sxxx" "vendor" "bin/hw/vendor.samsung.hardware.light-service"
ADD_TO_WORK_DIR "r9sxxx" "vendor" "lib64/android.hardware.light-V1-ndk_platform.so"
ADD_TO_WORK_DIR "r9sxxx" "vendor" "lib64/vendor.samsung.hardware.light-V1-ndk_platform.so"
LOG_STEP_OUT

# Audio HAL 업데이트
LOG_STEP_IN "- Audio HAL 업데이트 중..."
DELETE_FROM_WORK_DIR "vendor" "lib/android.hardware.audio.common@5.0-util.so"
DELETE_FROM_WORK_DIR "vendor" "lib/hw/android.hardware.audio.effect@5.0-impl.so"
DELETE_FROM_WORK_DIR "vendor" "lib/hw/android.hardware.audio@5.0-impl.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/android.hardware.audio.common@5.0-util.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/hw/android.hardware.audio.effect@5.0-impl.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/hw/android.hardware.audio@5.0-impl.so"
LOG_STEP_OUT

# RenderScript 제거
LOG_STEP_IN "- RenderScript 제거 중..."
DELETE_FROM_WORK_DIR "vendor" "bin/bcc_mali"
DELETE_FROM_WORK_DIR "vendor" "lib/libmalicore.bc"
DELETE_FROM_WORK_DIR "vendor" "lib/libclcore.bc"
DELETE_FROM_WORK_DIR "vendor" "lib/libclcore_neon.bc"
DELETE_FROM_WORK_DIR "vendor" "lib/libRSDriverArm.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/libLLVM_android_mali.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/libbcc_mali.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/libbccArm.so"
DELETE_FROM_WORK_DIR "vendor" "lib64/libclcore.bc"
DELETE_FROM_WORK_DIR "vendor" "lib64/libmalicore.bc"
DELETE_FROM_WORK_DIR "vendor" "lib64/libRSDriverArm.so"
LOG_STEP_OUT

# SELinux 규칙 수정
LOG_STEP_IN "- /vendor에서 SELinux 규칙 수정 중..."
sed -i "s/(allow snap_hidl hal_snap_service (service_manager (find)))/(allow snap_hidl hal_snap_service (service_manager (add find)))/g" "$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
echo "(allow surfaceflinger_31_0 ion_device_31_0 (chr_file (ioctl read write getattr lock append map open watch watch_reads)))" >> "$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
sed -i "/^\/dev\/ionfd2phys[[:space:]]/i /dev/ion                u:object_r:ion_device:s0" "$WORK_DIR/vendor/etc/selinux/vendor_file_contexts"
echo "(allow system_server_31_0 ap_device (dir (search)))" >> "$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
echo "(allow system_server_31_0 ap_device (file (ioctl read write getattr lock append map open watch watch_reads)))" >> "$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
echo "(allow system_app LogVideofilters_data_file (dir (search read open getattr)))" >> "$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
echo "(allow system_app LogVideofilters_data_file (file (read open getattr)))" >> "$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
echo "(allow platform_app LogVideofilters_data_file (dir (search read open getattr)))" >> "$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
echo "(allow platform_app LogVideofilters_data_file (file (read open getattr)))" >> "$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
echo "/data/vendor/LogVideofilters(/.*)? u:object_r:LogVideofilters_data_file:s0" >> "$WORK_DIR/vendor/etc/selinux/vendor_file_contexts"
sed -i '/^(type kgsl_device)$/a (type LogVideofilters_data_file)' "$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
sed -i '/^(type LogVideofilters_data_file)$/a (roletype object_r LogVideofilters_data_file)' "$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
LOG_STEP_OUT

# 노드 권한 수정
LOG_STEP_IN "- /vendor/etc/ueventd.rc에서 노드 권한 수정 중..."
echo "/dev/jsqz                 0660   mediacodec     camera" >> $WORK_DIR/vendor/etc/ueventd.rc
echo "/sys/class/lcd/panel/smooth_dim 0660 system system" >> $WORK_DIR/vendor/etc/ueventd.rc
printf '\non boot\n    chown system system /sys/class/lcd/panel/smooth_dim\n    chmod 0660 /sys/class/lcd/panel/smooth_dim\n' >> "$WORK_DIR/system/system/etc/init/hw/init.rc"
LOG_STEP_OUT

# cpuset 추가
LOG_STEP_IN "- /vendor/etc/init/init.exynos9820.rc에 cpuset 추가 중..."
for cpuset in "sf" "foreground-boost"; do
    LOG "- $cpuset cpuset 추가 중..."
    {
        echo ""
        echo "on init"
        echo "    mkdir /dev/cpuset/$c"
        echo "    copy /dev/cpuset/cpus /dev/cpuset/$c/cpus"
        echo "    copy /dev/cpuset/mems /dev/cpuset/$c/mems"
        echo "    chown system system /dev/cpuset/$c"
        for f in "tasks" "cgroup.procs" "cpus"; do
            echo "    chown system system /dev/cpuset/$c/$f"
            echo "    chmod 0664 /dev/cpuset/$c/$f"
        done
    } >> "$WORK_DIR/vendor/etc/init/init.exynos9820.rc"
done
LOG_STEP_OUT

# /vendor/odm/etc/build.prop 수정
LOG_STEP_IN "- /vendor/odm/etc/build.prop 수정 중..."
touch "$WORK_DIR/vendor/odm/etc/build.prop"

for prop in \
    "ro.odm.product.cpu.abilist=arm64-v8a" \
    "ro.odm.product.cpu.abilist32=" \
    "ro.odm.product.cpu.abilist64=arm64-v8a" \
    "ro.zygote=zygote64" \
    "dalvik.vm.dex2oat64.enabled=true"
do
    key="${prop%%=*}"
    if grep -q "^${key}=" "$WORK_DIR/vendor/odm/etc/build.prop"; then
        sed -i "s|^${key}=.*|${prop}|" "$WORK_DIR/vendor/odm/etc/build.prop"
    else
        echo "$prop" >> "$WORK_DIR/vendor/odm/etc/build.prop"
    fi
done
LOG_STEP_OUT
