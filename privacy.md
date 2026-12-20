# Poli View - what a crash report sends

Poli View can send a crash report to the developer. It is **on by default** and you can switch it off at any time: menu Settings > Send Crash Reports Automatically (or `SendCrashReports=0` in the `[Reports]` section of `PoliConfig.ini`). `PoliView.exe /noreport` switches it off for one run.

## When

- When Poli View crashes, stops answering, does not close, or ends without a word, the next start sends one small report, about 10 seconds after its window is up. A failure is tried again at the next start; reports older than 14 days are dropped.
- At most 5 reports a day, and one per kind of problem a day.
- "Information > Report A Problem..." sends a note only when you press Send, after showing you the exact text ("Show What Is Sent"). What you attach is your choice; all three boxes start unticked.

## What is sent

- The kind of event, the Poli View version and build, the Windows version.
- The error text and the call stack, the last 500 lines of that session's log, and your settings from `PoliConfig.ini`.
- How long the session lasted.
- In a problem report: the text you typed, an e-mail address only if you typed one, and what you ticked.
- Each report is signed in anonymously with a random identifier made for that sending; it is not linked to you.

## What is never sent

- Names or paths of your files and folders (they are replaced by `<file>`, `<path>` or `%USERPROFILE%`), your Windows user name (`<user>`), the lists of recent files, positions and subtitle choices (only a count), pictures or video.
- The name of the open file in a problem report, unless you tick that box (the name only, never the folder).

## Where and how long

The reports go to a Google Firebase project of the developer (Firestore, European region) and are deleted after 180 days. Only the developer reads them.

# The update check (on by default, switch off in the menu)

Once a day Poli View reads two small files from its releases page (`github.com/milika/PoliViewPublic`): an ordinary HTTPS download with a fixed program name and no identifier. It installs nothing by itself. Information > Check For Updates Automatically switches it off.

# Online subtitles (on by default, switch off in Settings)

Settings > Find Missing Subtitles Online (`OnlineSubtitles=0` in `PoliConfig.ini` turns it off) makes Poli View ask two free subtitle services, with no account and no key, what they have for the video that plays: BSPlayer (`api.bsplayer-subtitles.com`) and OpenSubtitles (`rest.opensubtitles.org`). Sent to both: the size of the video file and a 64-bit hash made from its first and last 64 KB. Sent to OpenSubtitles besides: the title words of the file name (`The Big Sleep 1946` from `The.Big.Sleep.1946.1080p.BluRay.mkv`), never the folder. The list is shown in the Subtitle menu, one section per service. A subtitle is downloaded only when you pick it, and it is saved next to the video (`<video>.<language>.srt`) so the video finds it the next time you open it; the file's first line says where it came from (`Source: <link> | Original description: <the service's name for it>`, in the comment form of its format; the subtitle itself is unchanged); if the folder cannot be written it is kept in memory only. Off means nothing is sent.

# Subtitle translation (only when you use it)

Subtitle > Translate Subtitle... translates an English subtitle into another language **on your computer**: the text of the subtitle is never sent anywhere. The one network use is the **model download**, the first time a model is needed (the form shows its name, its size and its licence before it starts, and you can cancel): the small model (Opus-MT, 223 MB) comes from Poli View's releases page on GitHub (`github.com/milika/PoliViewPublic`, tag `models-opus-en-sh-1`), the optional large one (NLLB-200, 912 MB) from Hugging Face (`huggingface.co`). Each file is an ordinary HTTPS download (with your Windows proxy settings) that sends what any download sends - your IP address and the program name `PoliView` - and nothing about you, your files or your subtitles; it is checked against a fixed size and SHA-256, and only these hosts are accepted, redirects included. The models are kept in `models\translate\` beside `PoliView.exe` and never downloaded again; deleting the folder removes them. If you pick an online subtitle (see above) as the source, that subtitle is downloaded the way the Subtitle menu does it. The translated file is saved next to the video (`<video>.<language>.srt`) and its first line says `Source: ... | Translated by Poli View (<model>)`. Nothing else is sent; without the menu item nothing happens.

# Text reader models (only when you switch it on)

Settings > Read Text In Pictures Automatically is **off** until you switch it on. Switching it on, when its two model files are not next to the program, shows one question (the size, the source, the licence) and then downloads them **once** from Hugging Face (`huggingface.co`, the official `PaddlePaddle/PP-OCRv6_small_det_onnx` and `PP-OCRv6_small_rec_onnx` repositories, pinned to one revision) into the `models\ocr` folder beside `PoliView.exe`: 31 MB, an ordinary HTTPS download (with your Windows proxy settings) that sends what any download sends - your IP address and the program name `PoliView` - and nothing about you, your files or your pictures. Each file is checked against a fixed size and SHA-256 and only `huggingface.co` and its file hosts are accepted, redirects included. **If you leave the switch on and the files are gone** (you deleted `models\ocr`, or copied the program without it), Poli View downloads them again by itself, in the background, a few seconds after the first picture or video is on screen - once per start, with a line on the screen, without asking; switch the item off to stop that. The pictures themselves are read on your PC and never leave it; nothing else about the text reader uses the network.

# Jellyfin (only when you use it)

"Open From Jellyfin..." talks **only to the server whose address you give**, and nothing is sent before you open that window. Signing in sends your user name and password to that server (over `https` if the address says so; a plain `http` address sends them unencrypted), together with the program name `PoliView`, its version, the word `PC` and a random identifier made once for this copy. The password is never stored. With **Stay signed in** the server's access token is kept in `PoliConfig.ini` (`[Jellyfin]`, readable text: anyone with the folder can use it until you press Sign out or revoke it in the Jellyfin dashboard); with it off nothing of the sign-in is kept. Opening the window again with a stored sign-in asks that server who you are. Signed in, the window asks it for your libraries, their lists, a series' episodes and what you type in Search; `W` changes the watched mark on the server. Playing an item asks the server how it plays (with a list of the formats Poli View can show) and where you stopped and streams it from that server, the token in a request header and not in the address. While it plays, **that server is told** that you started it, where you are (every 10 seconds, and at pause, resume and a jump) whether it is paused, and where you stopped, as every Jellyfin player does; it uses this for resume and for marking a film watched, and shows it in its dashboard. Next, Previous or the end of an episode asks the server about that item, its series' episodes and how the neighbouring one plays. Opening the season list (Tab) beside an episode asks the same about it and its series' episodes, again for each episode while the list is wanted; a click there asks how that one plays. The big-text view (`--jellyfin-simple`) asks the server about the item it names and, for a series, its episodes with your watched marks - at the start, whenever it comes to the front, and with `F5`. **Send to Desktop** writes a shortcut on your desktop and asks the server nothing: it holds the item's name and `jellyfin:` key (the ids of the server and the item) and the path of your settings file if you gave one, never the password, the token or your user name. A subtitle file the server keeps beside a film is listed without asking anything more; picking it downloads it from that server into memory, and nothing is saved. For a film the server **converts**, the one in your preferred subtitle language is downloaded that way by itself. No online subtitle service is asked about a server film. **Find servers**, only when you press it, sends one broadcast with the fixed text `who is JellyfinServer?` to your local network (UDP port 7359) and lists the answers. Quick Connect asks the server for a code and then every 5 seconds whether you have typed it. With limits set in **Jellyfin Settings...**, the question how an item plays also names them (largest bitrate and picture size, formats to convert, stereo). **Test speed** in that dialog, and **Automatic** before a film starts (at most every 10 minutes), download a block of test data (1 to 11 MB) from that server to measure the connection. The token and the password are never written to the log, the diary or a crash report, and a crash report leaves the `[Jellyfin]` server, user and token out of your settings.

# YouTube (only when you use it)

- `www.youtube.com` receives the search words you submit and the video, channel and playlist IDs needed to open the items you choose or find what comes next. To load another page or a channel tab, Poli View sends back the tokens YouTube supplied. These requests send client profile information. Playback setup also uses an anonymous visitor ID issued by YouTube for that open.
- `googlevideo.com` hosts serve the video and sound through stream addresses supplied by YouTube. `i.ytimg.com` receives the video IDs when Poli View asks for thumbnails. The services see your IP address and ordinary HTTPS request information.
- Poli View uses no YouTube account or browser cookies. Search, browsing, playback setup and thumbnail requests have cookies disabled. The YouTube requests include no information about your local files. Search words and thumbnails are kept in memory. If Remember Time is on, the video ID and playback position can be saved locally in `PoliHistory.ini`.

# The problem diary (off unless switched on)

`Diary=1` in `[Settings]` of `PoliConfig.ini` (the speed test switches it on in your own Poli View, and says so) makes Poli View keep a small text log, `logs\diary-1.txt` and `diary-0.txt` (at most 256 KB each, the older one is dropped): one line per event, such as the start (version, Windows, screens and their scale), where the window was put, a video opened or closed, the sound output started or stopped. It holds no file name and no folder (a file is named by its extension only), no user and no computer name. Nothing is sent by the program: the diary stays in the `logs` folder until the speed test (`run.bat`) copies it into `send-to-us.zip`, which you send yourself. `Diary=0` (or deleting the file) ends it.

# The screen saver

`PoliViewSaver.scr` makes no network call and sends nothing. It reads the pictures in the folders named in `[Saver]` of `PoliConfig.ini` (none named: your Pictures folder) and writes `logs\PoliSaver.log` beside it. *Use as screen saver* writes Windows' own screen saver setting (`SCRNSAVE.EXE`, `ScreenSaveActive` in the current user's `Control Panel\Desktop`); *Stop using it* puts the old values back.
