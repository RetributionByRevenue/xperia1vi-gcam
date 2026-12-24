f=/data/data/org.codeaurora.snapcam/shared_prefs/org.codeaurora.snapcam_preferences.xml
sed -i -E "s#(name=\"bl_key\">)[0-9]+<#\11<#; s#(name=\"lens_bl_key\">)[^<]*<#\10<#" $f
grep -oE "name=\"(bl_key|lens_bl_key)\">[^<]*<" $f
