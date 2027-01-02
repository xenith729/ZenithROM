SOURCE_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$SOURCE_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$SOURCE_FIRMWARE")"
TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"

# [
EXTRACT_APEX_PAYLOAD() {
    local TMP_ROOT="$1"

    LOG_STEP_IN "- apex_payload.img를 압축 해제하는 중..."

    if ! sudo -n -v &> /dev/null; then
        LOG "\033[0;33m! 사용자에게 루트 비밀번호를 요청합니다\033[0m"
        if ! sudo -v 2> /dev/null; then
            ABORT "APEX 이미지를 압축 해제하기 위해 루트 권한이 필요합니다."
        fi
    fi

    LOG_STEP_OUT

    mkdir -p "$TMP_ROOT/unknown/apex_payload"
    mkdir -p "$TMP_ROOT/tmp_out"
    EVAL "sudo mount -o ro \"$TMP_ROOT/unknown/apex_payload.img\" \"$TMP_ROOT/tmp_out\""
    EVAL "sudo cp -a -T \"$TMP_ROOT/tmp_out\" \"$TMP_ROOT/unknown/apex_payload\""
    sudo chown -hR "$(whoami):$(whoami)" "$TMP_ROOT/unknown/apex_payload"
    if [ -d "$TMP_ROOT/unknown/apex_payload/lost+found" ]; then
        rm -rf "$TMP_ROOT/unknown/apex_payload/lost+found"
    fi

    LOG "- apex_payload.img에 대한 fs_config/file_context 생성 중..."

    EVAL "sudo find \"$TMP_ROOT/tmp_out\" | sudo xargs -I \"{}\" -P \"$(nproc)\" stat -c \"%n %u %g %a capabilities=0x0\" \"{}\" > \"$TMP_ROOT/unknown/fs_config-apex_payload\""
    EVAL "sudo find \"$TMP_ROOT/tmp_out\" | sudo xargs -I \"{}\" -P \"$(nproc)\" sh -c 'echo \"\$1 \$(getfattr -n security.selinux --only-values -h --absolute-names \"\$1\")\"' \"sh\" \"{}\" > \"$TMP_ROOT/unknown/file_context-apex_payload\""
    sort -o "$TMP_ROOT/unknown/file_context-apex_payload" "$TMP_ROOT/unknown/file_context-apex_payload"
    sort -o "$TMP_ROOT/unknown/fs_config-apex_payload" "$TMP_ROOT/unknown/fs_config-apex_payload"
    sed -i -e "s|$TMP_ROOT/tmp_out |/ |g" -e "s|$TMP_ROOT/tmp_out||g" "$TMP_ROOT/unknown/file_context-apex_payload"
    sed -i -e "s|\.|\\\.|g" -e "s|\+|\\\+|g" -e "s|\[|\\\[|g" \
        -e "s|\]|\\\]|g" -e "s|\*|\\\*|g" "$TMP_ROOT/unknown/file_context-apex_payload"
    sed -i -e "s|$TMP_ROOT/tmp_out | |g" -e "s|$TMP_ROOT/tmp_out/||g" "$TMP_ROOT/unknown/fs_config-apex_payload"

    EVAL "sudo umount \"$TMP_ROOT/tmp_out\""
    rm -rf "$TMP_ROOT/tmp_out" "$TMP_ROOT/unknown/apex_payload.img"
}

REPLACE_RUNTIME_APEX() {
    local TMP_ROOT="$1"
    local TMP_SOURCE="$2"

    cp -f "$TMP_SOURCE/unknown/apex_payload/bin/linkerconfig" \
        "$TMP_ROOT/unknown/apex_payload/bin/linkerconfig"
}

REPLACE_I18N_APEX() {
    local TMP_ROOT="$1"
    local TMP_SOURCE="$2"
    local BASE_STEM SOURCE_STEM LIST

    cp -a "$TMP_SOURCE/unknown/apex_payload/lib64/." "$TMP_ROOT/unknown/apex_payload/lib64/"

    cp -f "$TMP_SOURCE/unknown/apex_payload/javalib/core-icu4j.jar" \
        "$TMP_ROOT/unknown/apex_payload/javalib/core-icu4j.jar"

    BASE_STEM="$(grep -o 'icudt[0-9]*l' "$TMP_ROOT/unknown/fs_config-apex_payload" | head -n 1)"
    SOURCE_STEM="$(basename "$(find "$TMP_SOURCE/unknown/apex_payload/etc/icu" -maxdepth 1 -name "icudt*.dat" | head -n 1)" .dat)"

    cp -f "$TMP_SOURCE/unknown/apex_payload/etc/icu/"*.dat \
        "$TMP_ROOT/unknown/apex_payload/etc/icu/"

    if [[ -n "$BASE_STEM" && "$BASE_STEM" != "$SOURCE_STEM" ]]; then
        for LIST in file_context-apex_payload fs_config-apex_payload; do
            grep -F "$BASE_STEM" "$TMP_ROOT/unknown/$LIST" \
                | sed "s|$BASE_STEM|$SOURCE_STEM|g" >> "$TMP_ROOT/unknown/$LIST"
            sort -o "$TMP_ROOT/unknown/$LIST" "$TMP_ROOT/unknown/$LIST"
        done
    fi
}

BUILD_MIXED_APEX() {
    local APEX="$1"
    local SOURCE_APEX="$2"
    local APEX_KEY="$3"
    local REPLACE_FUNC="$4"
    local APEX_NAME="${APEX##*/}"
    local TMP_ROOT="$TMP_DIR/${APEX_NAME%.apex}_apex"
    local TMP_SOURCE="$TMP_DIR/${APEX_NAME%.apex}_apex_source"
    local CERT_PREFIX="aosp"
    local SALT

    LOG_STEP_IN "- ${APEX_KEY} APEX를 수정하는 중..."

    rm -rf "$TMP_ROOT" "$TMP_SOURCE"

    LOG "- ${APEX//$WORK_DIR/}를 디코딩하는 중..."
    EVAL "apktool d -j \"$(nproc)\" -o \"$TMP_ROOT\" -r \"$APEX\""
    LOG "- ${SOURCE_APEX//$WORK_DIR/}를 디코딩하는 중..."
    EVAL "apktool d -j \"$(nproc)\" -o \"$TMP_SOURCE\" -r \"$SOURCE_APEX\""

    EXTRACT_APEX_PAYLOAD "$TMP_ROOT"
    EXTRACT_APEX_PAYLOAD "$TMP_SOURCE"

    "$REPLACE_FUNC" "$TMP_ROOT" "$TMP_SOURCE"
    rm -rf "$TMP_SOURCE"

    LOG "- apex_payload.img를 빌드하는 중..."
    "$SRC_DIR/scripts/build_fs_image.sh" "ext4" --no-avb \
        -o "$TMP_ROOT/unknown/apex_payload.img" -p "system" \
        "$TMP_ROOT/unknown/apex_payload" "$TMP_ROOT/unknown/file_context-apex_payload" "$TMP_ROOT/unknown/fs_config-apex_payload" \
        > /dev/null
    rm -rf "$TMP_ROOT/unknown/apex_payload" "$TMP_ROOT/unknown/file_context-apex_payload" "$TMP_ROOT/unknown/fs_config-apex_payload"

    LOG "- AVB로 apex_payload.img를 서명하는 중..."
    # https://android.googlesource.com/platform/system/apex/+/refs/tags/android-16.0.0_r4/apexer/apexer.py#689
    SALT="$(sha256sum "$TMP_ROOT/unknown/apex_manifest.pb" | cut -d " " -f 1)"
    # https://android.googlesource.com/platform/system/apex/+/refs/tags/android-16.0.0_r4/apexer/apexer.py#682
    EVAL "avbtool add_hashtree_footer --do_not_generate_fec --algorithm \"SHA256_RSA4096\" --hash_algorithm \"sha256\" --key \"$SRC_DIR/security/avb/testkey_rsa4096.pem\" --prop \"apex.key:$APEX_KEY\" --salt \"$SALT\" --image \"$TMP_ROOT/unknown/apex_payload.img\""
    # https://android.googlesource.com/platform/build/+/refs/tags/android-16.0.0_r4/tools/releasetools/common.py#3775
    EVAL "avbtool extract_public_key --key \"$SRC_DIR/security/avb/testkey_rsa4096.pem\" --output \"$TMP_ROOT/unknown/apex_pubkey\""

    LOG "- ${APEX//$WORK_DIR/}를 빌드하는 중..."
    mkdir -p "$TMP_ROOT/build/apk"
    cp -a "$TMP_ROOT/original/META-INF" "$TMP_ROOT/build/apk/META-INF"
    EVAL "apktool b -j \"$(nproc)\" \"$TMP_ROOT\""
    mv -f "$TMP_ROOT/dist/$(basename "$APEX")" "$APEX"

    LOG "- ${APEX//$WORK_DIR/}를 서명하는 중..."
    $ROM_IS_OFFICIAL && CERT_PREFIX="unica"
    # https://android.googlesource.com/platform/build/+/refs/tags/android-16.0.0_r4/tools/releasetools/apex_utils.py#394
    EVAL "signapk -a 4096 --align-file-size \"$SRC_DIR/security/${CERT_PREFIX}_platform.x509.pem\" \"$SRC_DIR/security/${CERT_PREFIX}_platform.pk8\" \"$APEX\" \"$APEX.signed\""
    mv -f "$APEX.signed" "$APEX"

    rm -rf "$TMP_ROOT"
    LOG_STEP_OUT
}
# ]

if compgen -G "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/lib/*.so" > /dev/null; then
    LOG "- 타겟 디바이스에서 32-bit HAL 지원을 확인했습니다."

    LOG_STEP_IN "- 32-bit 블롭 추가 중..."
    ADD_TO_WORK_DIR "r11sxxx" "system" "system/lib" 0 0 644
    DELETE_FROM_WORK_DIR "system" "system/lib/libnfc_sec_jni.so"

    ADD_TO_WORK_DIR "r11sxxx" "system" "system/apex/com.android.i18n.apex"
    ADD_TO_WORK_DIR "r11sxxx" "system" "system/apex/com.android.runtime.apex"
    ADD_TO_WORK_DIR "r11sxxx" "system" "system/bin/bootstrap/linker"
    ADD_TO_WORK_DIR "r11sxxx" "system" "system/bin/bootstrap/linker_asan"
    LOG_STEP_OUT

    BUILD_MIXED_APEX \
        "$WORK_DIR/system/system/apex/com.android.runtime.apex" \
        "$FW_DIR/$SOURCE_FIRMWARE_PATH/system/system/apex/com.android.runtime.apex" \
        "com.android.runtime" "REPLACE_RUNTIME_APEX"

    BUILD_MIXED_APEX \
        "$WORK_DIR/system/system/apex/com.android.i18n.apex" \
        "$FW_DIR/$SOURCE_FIRMWARE_PATH/system/system/apex/com.android.i18n.apex" \
        "com.android.i18n" "REPLACE_I18N_APEX"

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

    LOG "- /vendor/build.prop에서 32-bit 지원 제거 중..."
    SET_PROP "vendor" "ro.vendor.product.cpu.abilist" "arm64-v8a"
    SET_PROP "vendor" "ro.vendor.product.cpu.abilist32" ""
    SET_PROP "vendor" "ro.vendor.product.cpu.abilist64" "arm64-v8a"
    SET_PROP "vendor" "ro.zygote" "zygote64"
    SET_PROP "vendor" "dalvik.vm.dex2oat64.enabled" "true"

    if [ -f "$WORK_DIR/vendor/odm/etc/build.prop" ]; then
        LOG "- /vendor/odm/etc/build.prop에서 32-bit 지원 제거 중..."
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
    fi
fi

unset SOURCE_FIRMWARE_PATH
unset -f EXTRACT_APEX_PAYLOAD REPLACE_RUNTIME_APEX REPLACE_I18N_APEX BUILD_MIXED_APEX
