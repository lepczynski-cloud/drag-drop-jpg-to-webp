# Drag & Drop JPG to WebP

A small personal utility for converting JPG and JPEG images to WebP on Windows and macOS.

Drag one or more images onto the Windows BAT file or the macOS app icon. The converted WebP files are saved next to the original images.

## Files

```text
.
├── convert.py
├── JPG_to_WEBP.bat
├── macos/
│   └── Install JPG to WEBP App.command
├── LICENSE
├── THIRD_PARTY_NOTICES.md
└── README.md
```

## Windows

### First use

1. Install Python 3 from [python.org](https://www.python.org/downloads/).
2. During installation, enable **Add Python to PATH**.
3. Keep `JPG_to_WEBP.bat` and `convert.py` in the same folder.
4. Drag one or more `.jpg` or `.jpeg` files onto `JPG_to_WEBP.bat`.

The BAT file checks whether Pillow is available and installs it automatically when needed. Internet access may therefore be required the first time it is used.

Watch how it works on YouTube - [Convert JPG to WEBP with One Drag on Windows #shorts](https://www.youtube.com/shorts/r7EH02lHO18)

<p align="center">
  <a href="JPG_to_WEBP_Win.gif">
    <img src="JPG_to_WEBP_Win.gif" alt="JPG to WebP on Windows demonstration" width="600">
  </a>
</p>

## macOS

### Installation

1. Install Python 3 from [python.org](https://www.python.org/downloads/macos/) if it is not already installed.
2. Keep the complete repository structure unchanged.
3. Open the `macos` folder.
4. Double-click `Install JPG to WEBP App.command`.

The installer creates `JPG to WEBP.app` in your personal Applications folder:

```text
~/Applications/JPG to WEBP.app
```

It also installs Pillow inside the application, so the app has its own Python environment.

### When macOS blocks the installer

The installer is not signed with an Apple Developer certificate, so macOS may block it the first time.

Depending on your macOS version, use one of these methods:

1. Try to open `Install JPG to WEBP App.command` once.
2. In the warning window, click the question mark or open **System Settings**.
3. Go to **Privacy & Security**.
4. Scroll to the **Security** section.
5. Find the message about `Install JPG to WEBP App.command` and click **Open Anyway** or **Allow Anyway**.
6. Confirm with your password or Touch ID if requested.
7. Open the installer again and confirm by clicking **Open**.

Alternatively, Control-click the file, select **Open**, and confirm. The exact button names can vary between macOS versions.

### Converting images

1. Open `~/Applications` in Finder.
2. Find `JPG to WEBP.app`.
3. Drag one or more JPG or JPEG files onto its icon.
4. The WebP files will be created next to the originals.

You can drag the app to the Dock for easier access.

### Removing the app

Delete `JPG to WEBP.app` from `~/Applications`. No separate uninstaller is required.

Watch how it works on YouTube - [Convert JPG to WEBP with One Drag on macOS #shorts](https://www.youtube.com/shorts/qB-Z4jAPE4Q)

<p align="center">
  <a href="JPG_to_WEBP_MacOS.gif">
    <img src="JPG_to_WEBP_MacOS.gif" alt="JPG to WebP on macOS demonstration" width="600">
  </a>
</p>

## Conversion behavior

- Supports `.jpg` and `.jpeg` files.
- Converts multiple files in one operation.
- Uses WebP quality 85.
- Corrects image orientation using EXIF data.
- Saves output files next to the source images.
- Replaces an existing WebP file with the same name.
- Processes everything locally and does not upload images.

Example:

```text
holiday-photo.jpg -> holiday-photo.webp
```

## Third-party software

This project uses [Pillow](https://github.com/python-pillow/Pillow) for image processing. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for attribution and licensing information.

## Disclaimer

This project is provided mainly for personal use and is shared in case it is useful to others.

Use it at your own risk. Always keep backups of important images. The author is not responsible for deleted, overwritten, corrupted, or otherwise damaged files, system problems, data loss, or any other consequences resulting from the use or misuse of this software.

## License

Released under the MIT License. See [LICENSE](LICENSE). The license also states that the software is provided without warranty and that the author is not liable for damages arising from its use.
