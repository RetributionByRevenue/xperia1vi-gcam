# GCam for the Sony Xperia 1 VI

Google Camera (GCam) 8.1.101, specialized for Sony's camera firmware on the
Xperia 1 VI (model SOG13). Based on BSG's MGC mod.

**[Download the APK](https://github.com/RetributionByRevenue/xperia1vi-gcam/releases/download/v8.1.101-xperia1vi-3/MGC_8.1.101_A9_GV2b_snap_xperia1vi-3.apk)** (85 MB)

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
adb install -r MGC_8.1.101_A9_GV2b_snap_xperia1vi-3.apk
```

### "App not installed" or a signature error

Another app with the package name `org.codeaurora.snapcam` is probably installed.
Uninstall it first, then try again.
Uninstalling deletes that app's settings, but not your photos.

## Make it yours

These are only starting points, so try the alternatives and change them to your
liking. The app remembers your choices, and updates keep them.

### Color mode

![The same scene in Natural, Rich and Vivid](docs/color-modes.jpg)

Tap the arrow at the top of the viewfinder, scroll to **COLOR MODE** and pick one:

- **Natural:** the camera's own color, with the most neutral whites.
- **Rich** (starting choice): warmer, with slightly yellow-green whites on the 1.0x lens.
- **Vivid:** the camera's own color with stronger saturation.

The mode applies from the next photo. The viewfinder doesn't preview it, so compare
the saved photos. Color depends on the light and on taste.

To fine-tune **Rich** for the 1.0x lens, tap the arrow, then the gear icon >
**Modules** > **Back (1.0)** > **Color Transform**.

### Photo shape

Photos start as 16:9, which fills more of the screen. To change it, tap the arrow at
the top and scroll to **RATIO**.

## Check your download

SHA-256:

```
c6b6ece88fe4df945ece1617d11e90a5d19a4a6aab23047ccc0106d7e3ad60a2
```

The APK is signed with a generic Android debug key, so the signature doesn't prove
who built it. Only install it from this repo, and compare the checksum.

## Repo contents

- `docs/`: pictures used on this page
- `patch/`: the code changes in this build ([details](patch/README.md))
- `scripts/`: test scripts, written for one setup and need editing to run elsewhere

## Credits and disclaimer

Google Camera is made by Google, and the mod this is based on is by BSG. This is an
unofficial build, not affiliated with or endorsed by Google, Sony or BSG. Provided
as is, with no warranty.
