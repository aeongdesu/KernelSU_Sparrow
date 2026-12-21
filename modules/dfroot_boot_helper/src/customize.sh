#!/system/bin/sh
DO_XML="/data/system/device_owner_2.xml"
BAK="/data/adb/.pico_dfroot_boot_do.orig.xml"
PKG="df.root"
COMP="$PKG/$PKG.BootReceiver"

ui_print "- Configuring PICO ProcessIntercept boot allow for $PKG"

if [ ! -f "$BAK" ] && [ -f "$DO_XML" ]; then
  if ! grep -q "$COMP" "$DO_XML" 2>/dev/null; then
    cp -a "$DO_XML" "$BAK"
    chmod 600 "$BAK"
  fi
fi

{
  printf '<?xml version="1.0" encoding="utf-8" standalone="yes" ?>\n'
  printf '<root>\n'
  printf '    <device-owner component="%s" />\n' "$COMP"
  printf '    <device-owner-context userId="0" />\n'
  printf '    <policy-engine-migration migratedToPolicyEngine="true" migratedPostUpgrade="true" />\n'
  printf '</root>\n'
} > "${DO_XML}.tmp"

chown 1000:1000 "${DO_XML}.tmp"
chmod 600 "${DO_XML}.tmp"
chcon u:object_r:system_data_file:s0 "${DO_XML}.tmp" 2>/dev/null || true
mv -f "${DO_XML}.tmp" "$DO_XML"

set_perm "$MODPATH/uninstall.sh" 0 0 0755
ui_print "- Done (reboot to apply)"
