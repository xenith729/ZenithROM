LOG "- /vendor/ueventd.rc 패치 중..."
EVAL "cat \"$MODPATH/ueventd.rc.diff\" >> \"$WORK_DIR/vendor/ueventd.rc\""
