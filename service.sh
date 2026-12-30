#!/system/bin/sh
# ColorOSは再起動でfabricated overlayを破棄するため、起動のたびに作り直す
until [ "$(getprop sys.boot_completed)" = 1 ]; do sleep 1; done
cmd overlay fabricate --target com.android.intentresolver --name NoDirectShare \
  com.android.intentresolver:integer/config_maxShortcutTargetsPerApp 0x10 0
cmd overlay enable --user 0 com.android.shell:NoDirectShare
