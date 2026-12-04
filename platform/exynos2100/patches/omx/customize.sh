LOG_STEP_IN "- OMX 패치 적용 중..."

OMX_POLICY="$WORK_DIR/vendor/etc/seccomp_policy/samsung.software.media.c2-base-policy"

if [ -f "$OMX_POLICY" ]; then
    LOG "- $OMX_POLICY에서 mremap 규칙 업데이트 중..."
    # 줄이 이미 존재하는 경우 교체
    sed -i 's/^mremap: arg3 == 3$/mremap: arg3 == 3 || arg3 == MREMAP_MAYMOVE/' "$OMX_POLICY"

    # 줄이 존재하지 않는 경우 추가
    if ! grep -q "mremap: arg3 == 3 || arg3 == MREMAP_MAYMOVE" "$OMX_POLICY"; then
        echo "mremap: arg3 == 3 || arg3 == MREMAP_MAYMOVE" >> "$OMX_POLICY"
    fi
fi

LOG_STEP_OUT