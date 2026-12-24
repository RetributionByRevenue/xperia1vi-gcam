# GCam tap-to-focus fix for Xperia 1 VI (SOG13)

Base: MGC_8.1.101_A9_GV2b_snap.apk (BSG). Output: MGC_8.1.101_A9_GV2b_snap_ctrlmode-fix.apk

## Bug
Tapping the preview sends a 3A capture request whose android.control.mode is -1
("unchanged" placeholder in class nic). The merge method nid.a() never replaced it,
so -1 reached the HAL as byte 0xFF. Sony's HAL (libsomc_camerahal.so,
validateCaptureSettings) rejects "Unsupported control mode 255" and puts the camera
device into a permanent error state -> every later request (incl. shutter) fails with
CAMERA_ERROR until the app is restarted. Qualcomm/Pixel HALs ignore the bad value.

## Patches (smali, apktool 3.0.3 `d -r` / `b`)
1. smali/nid.smali, method a(Lngi;Lngi;)Lngi;: after `nna.c(p1)`, if p1.a() == -1
   set result.a = p2.a() (current 3A state's control mode). Also `goto :goto_8` ->
   `goto/32` to stay in range.
2. smali_classes2/.../SignatureCheck.smali, vArebcxDGBuFdQQb(): return the original
   BSG certificate hex (bsg_cert_hex.txt) instead of the real APK signature, because
   the APK is re-signed with a debug key and the app verifies its own signature and
   also feeds that string into device detection (FixBSG.sCameraIDMUX / nww).

3. smali/qyv.smali (exposure-limit.patch) + new smali/com/ExposureLimit.smali:
   rear lenses use the camera's own SENSOR_INFO_EXPOSURE_TIME_RANGE maximum (1 s main,
   0.1 s ultrawide/tele) for exposure planning, and each capture request is clamped to
   that range. The HAL rejects longer exposures and the camera then stays in an error state.
4. smali/efn.smali (disable-dsp.patch), a()Z: always returns false, so HDR+ runs on the
   CPU. Opening a DSP session crashes in libcdsprpc.so (pack_proc_shared_buf_params).

5. New smali/com/DefaultSettings.smali, called at the start of CameraApp.onCreate()
   (default-settings.patch): writes these preferences only when they have no stored value,
   so the user's own choices are kept.
   - key_aspect_ratio = 0 (16:9)
   - c_t_key_2 = 1 (Color Transform "Fix Standart" for camera 2, the main 1.0x lens)
   - lens_bl_key = 0 (lens blacklist: hides camera 0, which duplicates camera 2; without it
     the app doesn't offer the 1.0x lens)

6. color-mode/ (color-mode.patch + new smali/com/ColorMode.smali): replaces the GOOGLE AWB
   row in the options menu with COLOR MODE, stored in color_mode_key for all modes and
   lenses. qyv.n() is wrapped so each shot's AwbInfo color matrix is set per mode:
   - 0 Rich: unchanged, uses the lens's Color Transform setting
   - 1 Natural: the frame's COLOR_CORRECTION_TRANSFORM
   - 2 Vivid: the same matrix with 1.4x saturation (Rec. 709 luma, greys unchanged)
   color-mode/edit_strings.py adds the menu text to resources.arsc by repointing unused
   string IDs (0x7f130539 to 0x7f130540) and hide_gawb_title.

Patches 3 to 6 are in MGC_8.1.101_A9_GV2b_snap_xperia1vi-3.apk, built on top of the
ctrlmode-fix APK.

Signed with uber-apk-signer 1.3.0 debug key (zipalign + v1/v2/v3).
Nothing in the fix requires root; root was only used to back up/restore shared_prefs
across the uninstall (signature changed) and to read the HAL library.
