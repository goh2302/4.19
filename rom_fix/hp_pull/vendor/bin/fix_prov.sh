#!/system/bin/sh
# Ulangi 2 menit supaya kalau ada yang mereset ke 0, langsung dibalikin
i=0
while [ $i -lt 24 ]; do
  [ "$(/system/bin/settings get global device_provisioned)" != "1" ] && /system/bin/settings put global device_provisioned 1
  [ "$(/system/bin/settings get --user 0 secure user_setup_complete)" != "1" ] && /system/bin/settings put --user 0 secure user_setup_complete 1
  i=$((i+1))
  sleep 5
done
