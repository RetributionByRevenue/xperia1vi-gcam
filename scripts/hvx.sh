f=/data/data/org.codeaurora.snapcam/shared_prefs/org.codeaurora.snapcam_preferences.xml
cp $f $f.bak2
for k in camera.hdr_hvx camera.hdr_postview_hvx; do
  grep -q "name=\"$k\"" $f && sed -i -E "s#(<boolean name=\"$k\" value=\")[a-z]+#\1false#" $f || sed -i "s#</map>#    <boolean name=\"$k\" value=\"false\" />\n</map>#" $f
done
grep -E "hdr_hvx|hdr_postview_hvx|AWB_FOR_HDR" $f
chown u0_a477:u0_a477 $f; chmod 660 $f; tail -3 $f
