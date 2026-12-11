TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"

if compgen -G "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/lib/*.so" > /dev/null; then
    LOG "- 타겟 펌웨어에서 32-bit HAL 지원을 확인했습니다."

    LOG_STEP_IN "- 32-bit 블롭 추가 중..."
    ADD_TO_WORK_DIR "r11sxxx" "system" "system/lib" 0 0 644
    DELETE_FROM_WORK_DIR "system" "system/lib/libnfc_sec_jni.so"

    ADD_TO_WORK_DIR "r11sxxx" "system" "system/apex/com.android.i18n.apex"
    ADD_TO_WORK_DIR "r11sxxx" "system" "system/apex/com.android.runtime.apex"
    ADD_TO_WORK_DIR "r11sxxx" "system" "system/apex/com.google.android.tzdata6.apex"
    ADD_TO_WORK_DIR "r11sxxx" "system" "system/bin/bootstrap/linker"
    ADD_TO_WORK_DIR "r11sxxx" "system" "system/bin/bootstrap/linker_asan"
    LOG_STEP_OUT

    LOG_STEP_IN "- 심볼릭 링크 생성 중..."
    ln -sf "/apex/com.android.runtime/bin/linker" "$WORK_DIR/system/system/bin/linker"
    ln -sf "/apex/com.android.runtime/bin/linker" "$WORK_DIR/system/system/bin/linker_asan"
    SET_METADATA "system" "system/bin/linker" 0 0 755 "u:object_r:system_file:s0"
    SET_METADATA "system" "system/bin/linker_asan" 0 0 755 "u:object_r:system_file:s0"

    ln -sf "/apex/com.android.runtime/lib/bionic/libc.so" "$WORK_DIR/system/system/lib/libc.so"
    ln -sf "/apex/com.android.runtime/lib/bionic/libdl.so" "$WORK_DIR/system/system/lib/libdl.so"
    ln -sf "/apex/com.android.runtime/lib/bionic/libdl_android.so" "$WORK_DIR/system/system/lib/libdl_android.so"
    ln -sf "/apex/com.android.runtime/lib/bionic/libm.so" "$WORK_DIR/system/system/lib/libm.so"
    SET_METADATA "system" "system/lib/libc.so" 0 0 644 "u:object_r:system_lib_file:s0"
    SET_METADATA "system" "system/lib/libdl.so" 0 0 644 "u:object_r:system_lib_file:s0"
    SET_METADATA "system" "system/lib/libdl_android.so" 0 0 644 "u:object_r:system_lib_file:s0"
    SET_METADATA "system" "system/lib/libm.so" 0 0 644 "u:object_r:system_lib_file:s0"
    LOG_STEP_OUT

    LOG_STEP_IN "- 프롭 설정 중..."
    SET_PROP "vendor" "ro.vendor.product.cpu.abilist" "arm64-v8a"
    SET_PROP "vendor" "ro.vendor.product.cpu.abilist32" ""
    SET_PROP "vendor" "ro.vendor.product.cpu.abilist64" "arm64-v8a"
    SET_PROP "vendor" "ro.zygote" "zygote64"
    SET_PROP "vendor" "dalvik.vm.dex2oat64.enabled" "true"
    SET_PROP "odm" "ro.odm.product.cpu.abilist" "arm64-v8a"
    SET_PROP "odm" "ro.odm.product.cpu.abilist32" ""
    SET_PROP "odm" "ro.odm.product.cpu.abilist64" "arm64-v8a"
    LOG_STEP_OUT
fi