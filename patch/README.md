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

Patches 3 and 4 are in MGC_8.1.101_A9_GV2b_snap_xperia1vi.apk, built on top of the
ctrlmode-fix APK.

Signed with uber-apk-signer 1.3.0 debug key (zipalign + v1/v2/v3).
Nothing in the fix requires root; root was only used to back up/restore shared_prefs
across the uninstall (signature changed) and to read the HAL library.
