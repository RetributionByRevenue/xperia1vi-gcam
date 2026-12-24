# GCam for the Sony Xperia 1 VI (tap-to-focus fix)

A patched build of BSG's Google Camera mod (MGC 8.1.101). In the original build,
tapping to focus on the Xperia 1 VI breaks the camera until the app is restarted.
This build fixes that.

**[Download the APK](https://github.com/RetributionByRevenue/xperia1vi-gcam/releases/download/v8.1.101-ctrlmode-fix/MGC_8.1.101_A9_GV2b_snap_ctrlmode-fix.apk)** (85 MB)

## Compatibility

- **Made for:** Xperia 1 VI, on the KDDI model SOG13.
- **Other Xperia phones:** untested. It may install and still not work properly.
- **Requires:** Android 9 or later, 64-bit ARM. Root is not needed.

## Install

1. On your phone, download the APK from the link above.
2. Open it. If Android asks, allow your browser or file manager to install unknown apps.
3. Tap **Install**. Play Protect may warn you because the app isn't from the Play Store.
4. Open the app and grant the camera, microphone and storage permissions.

Or from a computer with USB debugging turned on:

```bash
adb install MGC_8.1.101_A9_GV2b_snap_ctrlmode-fix.apk
```

### "App not installed" or a signature error

Another app with the package name `org.codeaurora.snapcam` is probably installed,
such as the original BSG "snap" build. Uninstall it first, then try again.
Uninstalling deletes that app's settings, but not your photos.

## Check your download

SHA-256:

```
741a715cb99f90ed2840c4c63f7b932463f4c07afcab124245d510760eb0c10a
```

The APK is signed with a generic Android debug key, so the signature doesn't prove
who built it. Only install it from this repo, and compare the checksum.

## What was changed

See [patch/README.md](patch/README.md) for the cause of the bug and the code changes.
The test scripts in `scripts/` were written for one setup and need editing to run elsewhere.

## Credits and disclaimer

Google Camera is made by Google, and the mod this is based on is by BSG. This is an
unofficial build, not affiliated with or endorsed by Google, Sony or BSG. Provided
as is, with no warranty.
