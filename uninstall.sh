#!/system/bin/sh
# overlayが再起動後も残るROM向け。起動を止めないよう裏で待つ
(
  until [ "$(getprop sys.boot_completed)" = 1 ]; do sleep 1; done
  cmd overlay disable --user 0 com.android.shell:NoDirectShare
) &
