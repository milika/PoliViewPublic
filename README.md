# Poli View

A portable picture, video, and sound viewer for 64-bit Windows — built for speed, accurate colour, and native HDR. Includes **PoliViewTV**, a 10-foot interface for TVs, and **PoliViewSaver**, a colour-managed screen saver. Nothing is installed: copy the folder anywhere (including a USB stick) and run `PoliView.exe`.

[All features](FEATURES.md) | [Screenshots](screenshots/README.md) | [Privacy](privacy.md) | [Licences](LICENCES.md)

## Main features

- **Fast, colour-accurate picture and document viewing:** Opens JPEG, PNG, BMP, GIF, TIFF, ICO, WebP, AVIF, HEIC, JPEG 2000, JPEG XL, SVG, PDF, Netpbm, PFM, and HJI (no camera RAW) with background decoding, neighbour prefetching, EXIF orientation, zoom/pan, colour picker loupe, highlighter, on-PC OCR text reading and searchable PDF export, crop, linear-light resize, save (PNG/AVIF/JPG), and print preview.
- **Full-featured video and music player:** Plays anything FFmpeg 8.1 supports with hardware decoding, frame stepping, key-frame and chapter jumps, seek-bar thumbnails, 0.25x–4x speed with pitch preservation, lossless video cutting, A-B loop, snapshots and contact sheets, smooth 4K starts and jumps on graphics cards with little memory, 2.0/5.1 audio with normalization and delay trim, and an oscilloscope waveform for music.
- **Linear-light colour pipeline and native HDR:** Decodes into linear-light floating-point RGB rendered through OpenGL shaders so scaling, tone mapping, ICC monitor/image profiles, *Easy Display Calibration* by eye, and HDR (PQ / HLG, BT.2020) all work on light values rather than gamma-encoded pixels.
- **Subtitles and on-PC translation:** External and embedded text, styled ASS/SSA via libass (including MKV-attached fonts), Blu-ray/DVD/DVB picture subtitles, optional online lookup (BSPlayer, OpenSubtitles), and local on-PC subtitle translation (single file, live as you watch, or whole folder).
- **Jellyfin and YouTube built in:** Browse, search, and stream from your own Jellyfin server (with Quick Connect, resume sync, transcoding limits, and desktop shortcuts) or search, watch, and download YouTube videos from the right-click menu or command line without browser cookies (optional DPAPI-encrypted sign-in for Home, Shorts, and Subscriptions).
- **PoliViewTV for the couch:** `PoliViewTV.exe` (in the same folder) presents your local folders, Jellyfin, and YouTube as large cards controlled with a remote, gamepad, or keyboard, with remappable controls, favorites, shared settings/sign-ins, interface size and screen-edge fitting for overscanning TVs, and a screensaver that can dim, black out, or play already watched videos as a TV channel.
- **Portable with optional Windows integration:** All settings stay in `PoliConfig.ini` beside the program; optionally add file associations, Explorer thumbnails (including video contact sheets) and preview panes, a Total Commander Lister plugin, and a colour-managed screen saver.

See the complete, feature-by-feature list in **[FEATURES.md](FEATURES.md)**.

## Download and install

Newest version: https://github.com/milika/PoliViewPublic/releases

### Windows 10 / 11 (one-line PowerShell install, no admin needed)

```powershell
irm https://github.com/milika/PoliViewPublic/raw/main/install.ps1 | iex
```

This downloads the newest release from this repository, verifies its SHA-256 against the release, unpacks it into `%LOCALAPPDATA%\Programs\PoliView`, adds a "PoliView" Start Menu shortcut (the same one Poli View creates when associating file types, so it is never duplicated), and starts Poli View. Run the same line again to update while keeping your `PoliConfig.ini` and `logs\`. It needs no administrator rights and writes nothing to the registry. To uninstall, delete that folder and the shortcut (undo any file associations in Poli View first).

To choose another folder or skip starting/shortcut creation, set `$env:POLIVIEW_DIR = 'D:\Apps\PoliView'`, `$env:POLIVIEW_NO_START = '1'`, or `$env:POLIVIEW_NO_SHORTCUT = '1'` before running the command. You can read the script at [install.ps1](install.ps1).

### Windows 7 / 8.1

First switch TLS 1.2 on once as administrator (GitHub refuses the older protocols used by old PowerShell):

```bat
powershell -nop -c "reg add 'HKLM\SOFTWARE\Microsoft\.NETFramework\v2.0.50727' /v SchUseStrongCrypto /t REG_DWORD /d 1 /f;reg add 'HKLM\SOFTWARE\Microsoft\.NETFramework\v2.0.50727' /v SystemDefaultTlsVersions /t REG_DWORD /d 1 /f;reg add 'HKLM\SOFTWARE\Wow6432Node\Microsoft\.NETFramework\v2.0.50727' /v SchUseStrongCrypto /t REG_DWORD /d 1 /f;reg add 'HKLM\SOFTWARE\Wow6432Node\Microsoft\.NETFramework\v2.0.50727' /v SystemDefaultTlsVersions /t REG_DWORD /d 1 /f;reg add 'HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Client' /v Enabled /t REG_DWORD /d 1 /f;reg add 'HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Client' /v DisabledByDefault /t REG_DWORD /d 0 /f;reg add 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings\WinHttp' /v DefaultSecureProtocols /t REG_DWORD /d 0xA00 /f;reg add 'HKLM\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Internet Settings\WinHttp' /v DefaultSecureProtocols /t REG_DWORD /d 0xA00 /f"
```

(The last two keys are KB3140245: WinHTTP, which Poli View's update check uses, has its own switch on Windows 7/8.1.)

Then run in Command Prompt or PowerShell (Windows 7 up to 11):

```bat
powershell -nop -c "iex((New-Object Net.WebClient).DownloadString('https://github.com/milika/PoliViewPublic/raw/main/install.ps1'))"
```

### Manual download

Download Poli View only from https://github.com/milika/PoliViewPublic/releases, unzip the folder anywhere, and run `PoliView.exe`.

## Requirements and Windows 7 / 8.1

- **OS:** 64-bit Windows (Windows 10 / 11 for all features; Windows 7 / 8.1 in legacy mode).
- **Windows 7 and 8.1:** The same download runs in a lighter mode using Direct3D 9 (with hardware decoding when available); pictures and music play as usual, and YouTube plays H.264 up to 720p. Left out in legacy mode: PDF, JPEG XL, and SVG; Save As Image, Crop, Resize, and Print; display calibration; picture subtitles (text subtitles are shown without ASS styling) and subtitle translation; reading text in pictures; and the music waveform line. On an old, weak PC expect video up to about 720p. A secure (`https`) Jellyfin server may need a Microsoft TLS update, and Poli View tells you which.
- **PoliViewTV:** Very old or slow PCs may not play 1080p in `PoliViewTV.exe`.
- **NVIDIA cards:** If driver power saving causes video stutter, Poli View can set *Prefer maximum performance* for `poliview.exe` in the first-start dialog or `Settings > Set NVIDIA To Maximum Performance`. To undo it: NVIDIA Control Panel > Manage 3D settings > Program Settings > Poli View > Power management mode.

## Privacy and network use

- **Update check (on by default):** Poli View checks once a day whether a newer version is on its releases page (`Settings > Check For Updates Automatically` switches it off). It sends only a request for a small version file, with a fixed program name and no identifier, and installs nothing by itself.
- **Crash reports (on by default):** When Poli View crashes or hangs, the next start can send a small crash report (the error, the end of the session log, and your settings — never file names, folders, or your user name). Switch it off in `Settings > Send Crash Reports Automatically`. `Information > Report A Problem...` sends only what you type and tick, after showing it to you.
- **Other optional network features:** Online subtitle lookup (BSPlayer, OpenSubtitles; switch off in Settings), one-time model downloads for on-PC OCR and subtitle translation (your pictures and subtitles never leave your PC), Jellyfin (talks only to the server you give, plus optional LAN discovery), and YouTube (no browser cookies; optional sign-in stored encrypted with Windows DPAPI).

Full details for every network feature (including PoliViewTV): [privacy.md](privacy.md).

## Safe with files you don't trust

Poli View opens pictures, subtitles, and videos from outside, so from version 2.0 the program itself is written in Rust, a memory-safe language. Third-party decoders (FFmpeg, libheif, pdfium, and more) are listed in [LICENCES.md](LICENCES.md); a few shipped DLLs carry a small import patch so they start on Windows 7, described there.

## Licence

Free to use, for personal and commercial use. All rights reserved. Do not redistribute modified copies; download Poli View only from its official releases page. Third-party parts are under their own licences (see [LICENCES.md](LICENCES.md)).
