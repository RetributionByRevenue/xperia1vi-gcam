#!/bin/bash
# one 1.0x shot in GCam; report stall/failure/saved
S=/tmp/claude-1000/-home-q/8cf8b8a2-fbee-4347-9bc0-3a0d280a5c3d/scratchpad
dump(){ adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1; adb shell cat /sdcard/ui.xml | tr -d '\r' > $S/ui.xml; python3 -I $S/ui.py $S/ui.xml; }
adb shell am force-stop org.codeaurora.snapcam; adb shell rm -f "/sdcard/DCIM/Camera/.pending-*" 2>/dev/null
adb shell monkey -p org.codeaurora.snapcam -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep 7
r=$(dump); for i in 1 2 3; do echo "$r" | grep -q "^'Take photo'" && break; xy=$(echo "$r" | grep -E "^'(Close forever\(ads\)|OK|Done|Got it)'" | head -1 | awk '{print $(NF-1),$NF}'); [ -n "$xy" ] && adb shell input tap $xy; sleep 2; r=$(dump); done
echo "$r" | grep -q "went wrong" && { echo "RESULT: error dialog at launch"; exit; }
shot=$(echo "$r" | grep "^'Take photo'" | awk '{print $(NF-1),$NF}'); lens=$(echo "$r" | grep -E "^'1.0x?'" | head -1 | awk '{print $(NF-1),$NF}')
echo "shutter=$shot lens1.0=$lens"
adb logcat -c; timeout 40 adb logcat -v time > $S/lc_t.txt 2>/dev/null & LP=$!
sleep 1; [ -n "$lens" ] && adb shell input tap $lens; sleep 2; adb shell input tap $shot; wait $LP 2>/dev/null
echo "HAL errors: $(grep -cE 'validateCaptureSettings failed|Invalid settings|Camera device [0-9] error' $S/lc_t.txt)"
echo "shot failures: $(grep -cE 'Shot Exception' $S/lc_t.txt)  stall msgs: $(grep -c 'might be stalled' $S/lc_t.txt)  STILL restarts: $(grep -c 'onStartStreaming,, [0-9], STILL' $S/lc_t.txt)"
grep -E "fxn:|fxh:" $S/lc_t.txt | head -2 | cut -c40-180
sleep 20; echo "files: $(adb shell ls -la /sdcard/DCIM/Camera | tr -d '\r' | grep -E '2026-10-28' | awk '{print $5, $8}' | paste -sd' ')"
