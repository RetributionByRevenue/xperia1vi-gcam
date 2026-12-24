# GCam for the Sony Xperia 1 VI

Google Camera (GCam) 8.1.101, specialized for Sony's camera firmware on the
Xperia 1 VI (model SOG13). Based on BSG's MGC mod.

**[Download the APK](https://github.com/RetributionByRevenue/xperia1vi-gcam/releases/download/v8.1.101-xperia1vi-2/MGC_8.1.101_A9_GV2b_snap_xperia1vi-2.apk)** (85 MB)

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
adb install -r MGC_8.1.101_A9_GV2b_snap_xperia1vi-2.apk
```

### "App not installed" or a signature error

Another app with the package name `org.codeaurora.snapcam` is probably installed.
Uninstall it first, then try again.
Uninstalling deletes that app's settings, but not your photos.

## Make it yours

The app starts with these settings. They're only a starting point, so try the
alternatives and change them to your liking:

| Setting | Starts as | Where to change it |
|---|---|---|
| Photo shape | 16:9, fills more of the screen | Arrow at the top of the viewfinder, then scroll to the ratio option |
| Color on the 1.0x lens | "Fix Standart": richer, warmer color, with slightly yellow-green whites | Arrow at the top > gear icon > **Modules** > **Back (1.0)** > **Color Transform** |

For more neutral whites, set **Color Transform** to **OFF**. Color is a matter of
taste and depends on the light, so compare a few options on your own photos.

The app remembers your choices, and updates keep them.

## Check your download

SHA-256:

```
0a72dd778dd443d618eccb937086eb56350fe18b5c71390822ffb93ad8b0a6cd
```

The APK is signed with a generic Android debug key, so the signature doesn't prove
who built it. Only install it from this repo, and compare the checksum.

## Repo contents

- `patch/`: the code changes in this build ([details](patch/README.md))
- `scripts/`: test scripts, written for one setup and need editing to run elsewhere

## Credits and disclaimer

Google Camera is made by Google, and the mod this is based on is by BSG. This is an
unofficial build, not affiliated with or endorsed by Google, Sony or BSG. Provided
as is, with no warranty.
