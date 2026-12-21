#!/system/bin/sh
DO_XML="/data/system/device_owner_2.xml"
BAK="/data/adb/.pico_dfroot_boot_do.orig.xml"

if [ -f "$BAK" ]; then
  cp -f "$BAK" "${DO_XML}.tmp"
  rm -f "$BAK"
else
  {
    printf '<?xml version="1.0" encoding="utf-8" standalone="yes" ?>\n'
    printf '<root>\n'
    printf '    <policy-engine-migration migratedToPolicyEngine="true" migratedPostUpgrade="true" />\n'
    printf '</root>\n'
  } > "${DO_XML}.tmp"
fi

chown 1000:1000 "${DO_XML}.tmp"
chmod 600 "${DO_XML}.tmp"
chcon u:object_r:system_data_file:s0 "${DO_XML}.tmp" 2>/dev/null || true
mv -f "${DO_XML}.tmp" "$DO_XML"
settings delete global device_owner_type >/dev/null 2>&1 || true
