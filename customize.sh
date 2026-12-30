if $BOOTMODE && ! pm path com.android.intentresolver >/dev/null 2>&1; then
  abort "! com.android.intentresolver not found. This ROM is not supported."
fi
