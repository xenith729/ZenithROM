for i in "boot" "dtb" "dtbo"; do
    LOG "- $i.img 교체 중..."

    if [[ -f "$WORK_DIR/kernel/$i.img" ]]; then
        EVAL "rm -f \"$WORK_DIR/kernel/$i.img\""
    fi

    EVAL "cp -a \"$MODPATH/image/$i.img\" \"$WORK_DIR/kernel/$i.img\""
done