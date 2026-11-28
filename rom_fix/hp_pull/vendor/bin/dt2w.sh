#!/vendor/bin/sh
# dt2w A02 (ilitek tsp) - ikut toggle Settings "Tap to wake" (secure double_tap_to_wake), default OFF
# struktur mengikuti script lama yang terbukti jalan (PATH + path absolut); log ke /data/local/tmp/dt2w.log
TSP=/sys/class/sec/tsp/cmd
LOG=/data/local/tmp/dt2w.log

sleep 15

export PATH=/system/bin:/system/xbin:/system/system_ext/bin:/vendor/bin:$PATH

echo "start $(/system/bin/id)" > $LOG

LAST=""
while true; do
    VAL=$(/system/bin/settings get secure double_tap_to_wake 2>> $LOG)
    if [ "$VAL" = "1" ]; then
        WANT=1
    else
        WANT=0
    fi
    if [ "$WANT" != "$LAST" ]; then
        /system/bin/echo "aot_enable,$WANT" > $TSP
        echo "VAL=[$VAL] WANT=$WANT rc=$?" >> $LOG
        LAST=$WANT
    fi
    sleep 3
done
