#!/bin/bash
# usage: tune81.sh "<Module label regex>" "<Option label regex>" "<Value label regex>" <tag>
S=/tmp/claude-1000/-home-q/8cf8b8a2-fbee-4347-9bc0-3a0d280a5c3d/scratchpad
dump(){ adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1; adb shell cat /sdcard/ui.xml | tr -d '\r' > $S/ui.xml; python3 -I $S/ui.py $S/ui.xml; }
find_tap(){ for i in 1 2 3 4 5 6 7 8 9 10; do r=$(dump); xy=$(echo "$r" | grep -E "^'$1'" | head -1 | sed -E 's/ checked=[a-z]+//' | awk '{print $(NF-1),$NF}'); y=${xy#* }; if [ -n "$xy" ] && [ "$y" -lt 2250 ] && [ "$y" -gt 150 ]; then adb shell input tap $xy; return 0; fi; adb shell input swipe 540 1700 540 900 400; sleep 1; done; echo "NOT FOUND: $1"; return 1; }
files(){ adb shell ls /sdcard/DCIM/Camera | tr -d '\r' | grep -c "^PXL"; }
if [ -n "$2" ]; then
  adb shell am force-stop org.codeaurora.snapcam
  adb shell "su -c 'am start -n org.codeaurora.snapcam/com.google.android.apps.camera.legacy.app.settings.CameraSettingsActivity'" >/dev/null 2>&1; sleep 3
  find_tap "Modules" || exit 1; sleep 2; find_tap "$1" || exit 1; sleep 2; find_tap "$2" || exit 1; sleep 2; find_tap "$3" || exit 1; sleep 1.5
  r=$(dump); echo "$2 -> $(echo "$r" | grep -A1 "^'$2'" | tail -1 | sed -E 's/ [0-9]+ [0-9]+.*$//')"
fi
adb shell am force-stop org.codeaurora.snapcam; sleep 1
adb shell monkey -p org.codeaurora.snapcam -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep 8
r=$(dump); echo "$r" | grep -qE "^'(OK|Done)'" && { xy=$(echo "$r" | grep -E "^'(OK|Done)'" | head -1 | awk '{print $(NF-1),$NF}'); adb shell input tap $xy; sleep 2; r=$(dump); }
echo "$r" | grep -q "went wrong" && { echo "ERROR DIALOG"; exit 1; }
before=$(files); shot=$(echo "$r" | grep "^'Take photo'" | awk '{print $(NF-1),$NF}'); adb shell input tap $shot
for w in 1 2 3 4 5 6 7 8; do sleep 5; [ "$(files)" -gt "$before" ] && break; done
echo "saved=$(( $(files) - before )) shotfail=$(adb logcat -d | grep -c 'Shot Exception')"; sleep 3
f=$(adb shell ls -t /sdcard/DCIM/Camera | tr -d '\r' | grep -E "^PXL" | head -1); adb pull "/sdcard/DCIM/Camera/$f" "$S/cmp/gcam_$4.jpg" >/dev/null 2>&1
python3 -I - "$S/cmp/gcam_$4.jpg" <<'PY'
import sys
from PIL import Image, ImageOps, ImageStat, ImageFilter
im=ImageOps.exif_transpose(Image.open(sys.argv[1])).convert('RGB'); g=im.convert('L'); w,h=g.size
c=g.crop((w//2-400,h//2-400,w//2+400,h//2+400)); lap=c.filter(ImageFilter.Kernel((3,3),[0,-1,0,-1,4,-1,0,-1,0],scale=1,offset=128)); sharp=ImageStat.Stat(lap).stddev[0]
stds=[ImageStat.Stat(g.crop((x,y,x+24,y+24))).stddev[0] for y in range(0,h-24,h//25) for x in range(0,w-24,w//25)]; stds.sort(); noise=stds[len(stds)//5]
st=ImageStat.Stat(im); r,gg,b=st.mean; ifd=im.getexif().get_ifd(0x8769); hist=g.histogram(); n=w*h
print(f"{sys.argv[1].split('/')[-1]}: fl={ifd.get(37386)} ISO={ifd.get(34855)} mean={st.mean[1]:.1f} sharp={sharp:.2f} noise={noise:.2f} r/g={r/gg:.3f} b/g={b/gg:.3f} shadows={100*sum(hist[:30])/n:.1f}% clipped={100*sum(hist[240:])/n:.1f}%")
PY
