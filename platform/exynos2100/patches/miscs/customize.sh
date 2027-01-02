# fstab 수정
LOG "- /vendor/etc/fstab.exynos2100 수정 중..."
LINE=$(sed -n "/^\/dev\/block\/by-name\/userdata/=" "$WORK_DIR/vendor/etc/fstab.exynos2100")
sed -i "${LINE}s/,fileencryption=aes-256-xts:aes-256-cts:v2//g" "$WORK_DIR/vendor/etc/fstab.exynos2100"
sed -i -e "/ODE/d" -e "/keydata/d" -e "/keyrefuge/d" "$WORK_DIR/vendor/etc/fstab.exynos2100"

# /vendor/build.prop 및 /vendor/etc/init/init.exynos2100.rc 수정
LOG "- /vendor/build.prop 및 /vendor/etc/init/init.exynos2100.rc에서 유효하지 않은 속성 제거 중..."
if [ -f "$WORK_DIR/vendor/build.prop" ]; then
    sed -i '/^\(net\.dns1\|net\.dns2\|persist\.demo\.hdmirotationlock\|ro\.em\.version\|vendor\.hwc\.exynos\.vsync_mode\|ro\.smps\.enable\|security\.securehw\.available\|security\.securenvm\.available\|ro\.apk_verity\.mode\)=/d' "$WORK_DIR/vendor/build.prop"
fi
if [ -f "$WORK_DIR/vendor/etc/init/init.exynos2100.rc" ]; then
    sed -i '/setprop \(persist\.rmnet\.mux\|persist\.rmnet\.data\.enable\|persist\.data\.wda\.enable\|persist\.data\.df\.agg\.dl_pkt\|persist\.data\.df\.agg\.dl_size\|ro\.crypto\.fuse_sdcard\) /d' "$WORK_DIR/vendor/etc/init/init.exynos2100.rc"
fi

# Vulkan 비활성화
LOG "- /system/build.prop에서 Vulkan 비활성화 중..."
SET_PROP "system" "debug.hwui.renderer" "skiagl"
