# Poli View - All Features

Every user-visible feature of Poli View (`PoliView.exe`), `PoliViewTV.exe`, and `PoliViewSaver.scr` as of release **2.8.0**. Network and privacy details for each online feature are in [privacy.md](privacy.md).

## Pictures and documents

- Opens JPEG (`.jpg` `.jpeg` `.jpe` `.jfif`), PNG, BMP, GIF (including animated GIF), TIFF (`.tif` `.tiff`), ICO, WebP, AVIF, HEIC, JPEG 2000 (`.jp2` `.jpf`), JPEG XL (`.jxl`), SVG, PDF, Netpbm (`.pbm` `.pgm` `.ppm` `.pnm` `.pam`, 8-bit and 16-bit), HDR `.pfm`, and `.hji` (Poli View's own HDR format); camera RAW is not supported.
- Decodes pictures in the background so the window stays responsive, prefetches the two neighbours on each side into a 10-image LRU cache, and applies EXIF orientation automatically.
- Walks folders in natural file-name order (`img2` before `img10`, wrapping around), skipping unreadable files during Next/Previous browsing.
- Remembers the last zoom level and viewport position when reopening pictures, and keeps the window's top-left corner and area steady while browsing (`Ctrl+L` locks the window size).
- Zooms with `+` / `-` (top-left anchored), `Ctrl` + mouse wheel (around the cursor), `*` (fit to window), `1` / `2` (100% / 50%), and pans with right-drag; toggles bicubic vs. pixel-art filtering (`F`) and draws a pixel grid at 16x zoom or higher.
- Rotates pictures 90 degrees counter-clockwise (`R`, view-only).
- Navigates multi-page TIFF and PDF documents page by page (`Left` / `Right`, `Home` / `End`, and `Tab` for the page list); password-protected PDFs prompt for a password kept in memory only, and PDF JavaScript is never executed.
- Selects a region by left-dragging to zoom into it, copy it (`Ctrl+C`), or crop it (`Enter`, `C`, or `Ctrl+Y`), with drag-to-move, 8 resize handles, and outside-corner rotation.
- Reads text from pictures and PDF/TIFF pages on your PC using downloaded PP-OCRv6 models (`Settings > Read Text In Pictures Automatically`, off by default), caches results locally, and copies text from the selection or whole picture (`Ctrl+Shift+C`).
- Saves a picture with its recognized text as a searchable one-page PDF (`Save Text As Searchable PDF...`).
- Dimmed Read Mode (`Shift+R`, enabled by default for PDFs) with mouse drag text selection (double-click word, triple-click line, quadruple-click paragraph) and in-page text search (`Ctrl+F`, case- and accent-insensitive).
- Colour picker loupe (`K`) showing a 5x5 magnified pixel grid, `#RRGGBB`, 8-bit RGBA, linear light values (including HDR values above 1.0), and cursor coordinates; `H` copies hex and `Shift+H` copies the full readout.
- Highlighter tool (`M`) that marks pictures like a translucent marker, picks a contrasting tint automatically over yellow regions, supports 32 levels of undo (`Ctrl+Z`), and carries into Copy, Save, and Print.
- Saves pictures (`F3` / `Shift+F3`) as 16-bit PNG, AVIF (Lossless, High quality 10-bit, or Low quality 8-bit), or JPG (quality 98), running in the background and writing atomically via a `.part` file.
- Crops and saves (`C` / `Ctrl+Y`) and resizes (`Ctrl+R`) in linear light with live preview, pixel or percentage sizing, preset sizes (including desktop work area and screen size), Half/Double buttons, and six filters (Triangle, Hermite, Mitchell, Bell, B-Spline, Lanczos).
- Prints (`Ctrl+P`) with a live page preview, printer and driver settings, orientation, fit/fill/actual/percentage scale, colour/grayscale/dithered black-and-white, DPI, margins, copies, crop-region printing, and multi-page PDF page ranges.
- Captures the entire monitor under the window (`Ctrl+Shift+S`) to `Pictures\Poli View` as an AVIF (producing an HDR AVIF on an HDR display).
- Moves the current file to the Recycle Bin after confirmation (`Shift+Del`, asking once more on drives without a Recycle Bin).

## Video playback

- Plays containers and codecs supported by FFmpeg 8.1 (`.mkv` `.mp4` `.avi` `.mov` `.m4v` `.webm` `.wmv` `.flv` `.mpg` `.mpeg` `.ts` `.m2ts` `.mts` `.3gp` `.ogv` and more) with hardware decoding (D3D11VA / DXVA2) and automatic software fallback.
- Sizes picture buffers to the graphics card's own memory, so 4K films no longer stutter after a start or a jump on cards with little memory.
- Supports `NoQualityFallback=1` in `PoliConfig.ini` to pause and notify instead of silently falling back to software decoding.
- Steps one frame forward or back (`Right` / `Left`, with a 24-frame instant back buffer), skips ±2 / ±5 / ±10 seconds (`Ctrl`, `Shift`, `Ctrl+Shift` + arrows, adding up while held), skips ±5 seconds with `Ctrl` + mouse wheel, and jumps between key frames (`\` / `/`) or chapters (`PgDn` / `PgUp`).
- Draws the control bar and seek preview in one row sized from the window: a narrow window shrinks the whole bar, and gaps in the seek line show where chapters start.
- Shows seek-bar hover previews with timestamp, chapter title, and a thumbnail frame, plus live key-frame scrubbing while dragging the seek bar; defers background thumbnail extraction on slow disks or network drives (`SlowStorage`).
- Adjusts playback speed from 0.25x to 4x (`-` / `+` or Rewind / Fast-forward buttons) with pitch-preserving time stretching and an automatic speed governor that steps down if the PC drops frames.
- Switches audio tracks, displays video tracks, repeats between two marks (`L`, A-B loop), and mirrors left-right (`X`) or flips top-bottom (`Y`).
- Remembers playback position per file (positions over 10 seconds), per-file audio and subtitle track choices, and preferred video window size (`1` / `2` or resizing).
- Chooses what happens at the end of a video (`Settings > At The End Of A Video`: Play The Next Video, Stop, or Close The Window) and supports random playlist order (`Playlist Random`).
- Cuts a video segment without re-encoding (`[` to mark start, `]` to mark end and save in the original container format).
- Saves frame snapshots (`P`) to `Pictures\Poli View` as AVIF (10-bit SDR or HDR), HJI (HDR), 16-bit PNG, or JPG, and generates a 12-frame contact sheet PNG (`T`); Save As Image, Resize And Save, Crop, and Print also work on the paused frame.
- Prevents the screen saver, display-off, and sleep while playing, with an optional setting (`Settings > Keep Screen On When Video Is Paused`) to hold the screen on while paused.
- Adds Play, Pause, and Stop buttons to the Windows taskbar thumbnail while a video is open, and supports hardware media keys.
- Shows a live stats panel (`J`, "stats for nerds") with codec, bitrate, decoder, target vs. actual speed, shown/dropped/ready frames, A/V sync, storage status, RAM, VRAM, CPU, and GPU usage.
- Offers a one-click setting for NVIDIA GPUs (`Set NVIDIA To Maximum Performance`, in the first-start dialog and Settings) to prevent driver power-saving stutter.

## Sound and music

- Plays MP3, M4A, M4B (audiobooks with chapters), AAC, FLAC, OGG, OGA, Opus, WAV, WMA, AIFF, MKA, AC3, EAC3, APE, WV, MP2, and other FFmpeg audio formats in the same window with seek bar, speed, and track switching.
- Displays embedded cover art when present, or a styled tag page with title, artist, album, year, and genre alongside a real-time GPU-drawn oscilloscope waveform (`SoundWaveform=0` turns it off).
- Outputs 2.0 stereo or 5.1 surround (`Settings > Audio Output`), offers audio normalization (`No`, `Whole Audio`, or `Per-Channel`), and trims audio delay by ±10 ms (`{` / `}`, -500 to +500 ms) for Bluetooth headphones and soundbars.
- Keeps music playback positions in a separate resume list and remembers a separate window size and position for audio files.

## Subtitles

- Loads external `.srt`, `.sub`, `.txt`, `.ass`, and `.ssa` files automatically or by drag-and-drop onto a playing video, with external subtitles preferred over embedded tracks and forced tracks used only when no full track is available.
- Renders embedded and external ASS / SSA subtitles with full styling (fonts, colours, positioning, fades, and MKV-attached fonts) via libass, renders plain-text subtitles in Poli View's configurable style, and displays Blu-ray (PGS), DVD, and DVB picture subtitles.
- Numbers subtitle tracks that have no language and no title, guesses the language of the text ones from their words (offline, shown as "guessed", only when clear), and lets a preferred subtitle language pick a guessed track when nothing was chosen.
- Toggles subtitles (`W`), adjusts timing in ±0.5 s steps (`,` / `.`), scales size from 40% to 300% (`(` / `)`), and lifts vertical position from 0% to 60% (`;` / `'`).
- Configures font, colours, outline, size, charset, and preferred audio/subtitle languages (ISO 639 codes) under `Settings > Subtitle And Language`.
- Searches BSPlayer and OpenSubtitles for missing subtitles without an account or API key (`Settings > Find Missing Subtitles Online`), listing results in the Subtitle Track menu and saving the chosen subtitle beside the video.
- Translates English subtitles (external `.srt`, embedded text, online results, or OCR'd Blu-ray/DVD picture subtitles) into another language locally on your PC using downloaded Opus-MT or NLLB-200 models (`Subtitle Track > Translate Subtitle...`).
- Translates English subtitles live while watching (`Subtitle Track > Translate As You Watch`, using Opus-MT) and batch-translates all videos under a folder (`Subtitle Track > Translate Folder...`).

## Colour and HDR

- Decodes images and video through a linear-light floating-point pipeline rendered via OpenGL shaders with ordered dithering, so scaling, tone mapping, and calibration operate on light values rather than gamma-encoded pixels.
- Displays HDR pictures and HDR video (PQ / HLG, BT.2020) in native HDR on an HDR monitor using a floating-point framebuffer, and tone-maps them to SDR displays otherwise.
- Applies the Windows monitor colour profile (or a custom `.icc` profile via `MonitorProfile`) to prevent oversaturation on wide-gamut displays, and converts pictures from their embedded ICC profiles (such as Display P3 or Adobe RGB).
- Includes *Easy Display Calibration* (`Settings > Easy Display Calibration`), a guided ~3-minute by-eye greyscale calibration wizard with presets, numeric entry, SDR/HDR support, and an Advanced Calibration mode for dark-grey banding.
- Includes *Image Display Adjustment* for monitor luminance (nits), brightness, saturation, contrast, pixel-art filtering, software video processing, and colour-blindness (deuteranopia) compensation.
- Runs a one-time graphics-card colour output check so colour rendering matches what the GPU actually outputs.

## Jellyfin

- Connects to your own Jellyfin server (`Open Jellyfin`) using username/password or Quick Connect, with optional LAN server discovery (`Find servers`) and optional saved sign-in (`Stay signed in` / `Sign out`).
- Browses *Continue watching*, *Next up*, video libraries, series, seasons, and episodes with column sorting, search (`/` or `Ctrl+F`), refresh (`F5`), and watched-status toggling (`W`).
- Lists music libraries with *Albums*, *Artists*, *Songs* and *Genres* views and searches artists, albums and songs; albums play on track by track (albums are built from the songs' tags when the server has none).
- Lists audio and video playlists in Poli View and plays them in their saved order from any entry.
- Shows watched progress bars on Jellyfin and YouTube lists, on PoliViewTV cards and in the local playlist panel.
- Streams films and episodes in Poli View from the server's resume position (`Shift+Enter` starts from the beginning), reports playback progress back to the server, walks episodes with Next/Previous and a 10-second auto-advance notice, and lists the season in the `Tab` side panel.
- Lists separate subtitle files hosted by the server under `Subtitle Track`, and automatically selects the preferred language subtitle when the server transcodes a film.
- Creates desktop shortcuts (`Send to Desktop` and `Send to Desktop - Big Text`) for films, series, seasons, or episodes; the large-text view (`--jellyfin-simple`) shows big rows with watched/resume badges and a Continue button.
- Limits transcoding bitrate (manual or automatic speed test), maximum resolution (480p to 2160p), HEVC/AV1/10-bit conversion, and stereo downmix in `Settings...`, with automatic first-start defaults for your PC (`Use detected`).

## YouTube

- Searches YouTube and opens video, playlist, or channel links directly (`Open YouTube` or on the command line) without requiring an account or browser cookies.
- Optionally signs in via Google's TV device-code flow (with a locally drawn QR code and spaced code), storing the session encrypted with Windows DPAPI, to browse your account's *Home*, *Shorts*, and *Subscriptions*.
- Navigates playlists and search results with `PgDn` / `PgUp`, views Up Next suggestions (`Ctrl+U`), opens a video's channel (`Alt+C`), switches between Videos and Playlists (`Alt+L`), repeats search (`F5`), and copies links from the row context menu.
- Plays a video whose HLS playlists YouTube does not serve from its separate video-only and audio-only files, and asks for new addresses when they are refused.
- Configures maximum resolution, preferred codec (VP9 or H.264), and HDR playback in `Settings > YouTube Settings...` with automatic first-start defaults for your PC (`Use detected`); plays H.264 up to 720p on Windows 7.
- Downloads a video's picture and sound into one `.mp4` or `.mkv` file without re-encoding, up to your YouTube quality setting, from **Download video** in a video row's right-click menu or with `--youtube-download=<url-or-id> [target]` on the command line; live streams and protected videos are refused.
- Switches the audio language of a video that has several (dubs), from the *Audio Track* menu or PoliViewTV's audio list: it reopens at the same place, the choice is remembered per video and sets the preferred audio language; the original plays by default.
- Live streams are not supported.

## PoliViewTV (10-foot TV interface)

- Separate executable (`PoliViewTV.exe`) in the same folder designed for TVs and couch use, controlled with a remote, XInput gamepad, keyboard, or mouse.
- Displays local drives and folders, Jellyfin libraries/home rows, and YouTube feeds/search as rows of large cards, sharing `PoliConfig.ini`, `PoliHistory.ini`, and Jellyfin/YouTube sign-ins with Poli View.
- Searches local files and folders, Jellyfin and YouTube together from **Search** at the top of the menu.
- Plays Jellyfin music; at the end of a song or episode the next track of the album or next episode of the series starts.
- Fits the interface to the TV screen in `Settings > Screen`: `Interface size (%)` scales menus and text from 80% to 130%, and `Screen edges` moves the picture area's corners inside a TV's overscan with the remote, keyboard, gamepad, or mouse.
- Includes a screensaver (`Settings > Screen`: Off, Dim, Black, or TV channel; Off by default) that starts after 1 to 60 minutes of inactivity when nothing is playing or playback is paused; any remote, keyboard, gamepad, or mouse input ends it. TV channel shuffles already watched local and Jellyfin videos with no immediate repeats and skips missing or failing files.
- Supports signing in to Jellyfin (Quick Connect or on-screen keyboard, with automatic LAN discovery when no server is saved) and YouTube (QR code) directly inside the TV interface, from Settings, the Home sign-in cards, or the first-run setup of a new install.
- The left navigation rail lists Jellyfin and YouTube only while signed in, updating at once on sign-in and sign-out. A saved account stays listed when its server does not answer.
- Manages Favorites for local files, folders, YouTube videos (saved locally up to 500 items), and Jellyfin items (synced with the Jellyfin server), accessible from the left navigation rail, card menu, and player screen.
- The home screen shows the time. Player overlay shows clock and finish time, title and metadata, transport and track controls, per-video YouTube quality picker, YouTube Like / Dislike / Subscribe buttons (when signed in), Favorite button, Fit / Fill / Stretch picture size (`Z` / `L3`), stats panel (`J`), seek bar with chapter marks and buffer progress, and a Suggestions grid below the seek bar.
- Supports YouTube recommendation feedback (*Not interested* and *Don't recommend channel*) and folder sorting (Name, Modified, Size) from the card menu.
- Remaps all 32 navigation, playback, track, and window controls across keyboard, remote, mouse, and gamepad in `Settings > Controls`.
- Speaks English, Serbian Cyrillic or Serbian Latin, chosen in first-run setup or Settings.
- Includes full-screen *Display calibration* (sharing the calibration file with Poli View), music waveform visualizer toggle, subtitle size and preferred audio/subtitle languages, slow-storage mode, and Jellyfin/YouTube quality settings.
- Supports `--kiosk` and `--windowed` command-line options alongside playback, track, subtitle, and Jellyfin CLI flags.

## Screen saver

- Ships `PoliViewSaver.scr` beside `PoliView.exe` to display pictures from chosen folders (one to three at a time across every monitor) using Poli View's colour pipeline, calibration, monitor profile, and HDR handling.
- Configures included folders, excluded folders, slide interval, and Windows screen saver registration/removal in `Settings > Screen Saver Settings...` (or `--saver-settings`).
- Supports `Right` / `Left` (next/previous screen), `Space` (pause), and `S` (save screenshot and shown pictures to Pictures) while running, with zero network access.

## Windows integration, portability and power tools

- Portable by design: no installer required, stores settings in `PoliConfig.ini` and history/playlists in `PoliHistory.ini` beside the executable, and writes nothing to the registry unless you opt into file associations or the screen saver.
- A file opened from Explorer or the command line appears without the start picture first.
- First-start dialog (*Welcome to Poli View*) lets you opt into file associations, the Total Commander plugin, and NVIDIA maximum performance in one step, and never reappears on later starts.
- Opens pictures, videos, and audio in separate single-instance windows by kind (or multiple windows via `/new` or `Allow Several Windows`), remembers each kind's window position, supports drag-and-drop playlists, and shows a floating `Tab` playlist panel.
- Draws its own slim title bar in the normal window, with square corners and a thin edge on every Windows version (`NativeCaption=1` in `PoliConfig.ini` brings back the Windows title bar).
- Keeps the title strip, playback controls and popups readable in small windows, using two rows of controls where the width needs it.
- Follows Windows Light/Dark theme automatically (or forced Light/Dark), supports fullscreen with auto-hiding cursor and edge-revealed title/transport bars, Always On Top, and Recent files filtered by media kind.
- Registers optional file associations (`Associate With Images / Videos / Sounds` or `Associate With Missing ...`), Explorer thumbnails (including video contact-sheet thumbnails with a local 1 GB WebP thumbnail cache), Explorer preview pane handlers, and a Total Commander Lister plugin (`F3` and `Ctrl+Q`).
- Shows detailed file metadata and loaded decoder versions in `Media Info` (`I`, savable to text), plus `Open File Location` and `Copy File Path`.
- Provides a full command-line interface (window placement, start/end times, A-B loop, speed, volume, tracks, subtitle file/delay, zoom/page, YouTube URLs, Jellyfin login/search/browse/play, `--ini`, `--noreport`, `--strict`, and MPC-HC `/slave` remote control).
- Checks for updates daily (optional, `Check For Updates Automatically` / `Check For Updates Now`) with signed release manifests and in-app `Install And Restart`, and offers opt-out crash reporting and a transparent `Report A Problem...` dialog.
- Runs on 64-bit Windows 10/11 and includes a lighter Direct3D 9 legacy mode (`Legacy=auto|on|off`) for Windows 7 and 8.1 and low-power PCs (`PerformanceMode=low`).
