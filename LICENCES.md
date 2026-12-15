# Poli View - third-party licences

Poli View is free to use, for personal and commercial use. The third-party parts are under their own licences: the list below says what each part is, where it comes from and which licence it has; the full texts follow as links.

## Components

```text
Poli View - third-party components
==================================

Poli View: Free to use, for personal and commercial use. All rights reserved. Do not redistribute
modified copies; download Poli View only from its official releases page. Third-party parts are
under their own licences (see https://github.com/milika/PoliViewPublic/blob/main/LICENCES.md).

The parts below are used UNMODIFIED. "Built here" = built by the Poli View author from the named
upstream source without changes. Their licence texts are available at the link above.

FFmpeg 8.1.3 - avcodec-62.dll avformat-62.dll avutil-60.dll swscale-9.dll swresample-6.dll
  Upstream: https://ffmpeg.org   Licence: LGPL-3.0-or-later (this build: --enable-version3, no --enable-gpl) - LGPL-3.0.txt
  Binary: BtbN FFmpeg-Builds, autobuild-2026-10-27-18-38, unmodified (n8.1.3 plus 24 commits of the release/8.1 branch, commit 92611900bb):
    https://github.com/BtbN/FFmpeg-Builds/releases/tag/autobuild-2026-10-27-18-38
    ffmpeg-n8.1.3-24-g92611900bb-win64-lgpl-shared-8.1.zip
    SHA-256: 6c6167da57decb941a0466b60d95f7f51e4edd6b2d79c24dc4860c1c15701292
  Source: https://ffmpeg.org/releases/ffmpeg-8.1.3.tar.xz  (signature: .tar.xz.asc, key https://ffmpeg.org/ffmpeg-devel.asc)
    and the branch commit https://git.ffmpeg.org/gitweb/ffmpeg.git/commit/92611900bb
  Unmodified. Configuration (read from avutil-60.dll): --enable-version3 --enable-shared --disable-static --disable-w32threads --enable-pthreads
    and the external libraries of the BtbN LGPL build (dav1d, aom, libvpx, libwebp, libass, freetype, fribidi, harfbuzz, openjpeg, openh264 ...),
    none of them GPL: --disable-libx264 --disable-libx265 --disable-libxvid --disable-libvidstab

libheif 1.23.5 - heif.dll   Upstream: https://github.com/strukturag/libheif   Licence: LGPL-3.0 - LGPL-3.0.txt
  Source: https://github.com/strukturag/libheif/releases/download/v1.23.5/libheif-1.23.5.tar.gz
    SHA-256: fd9036064c4432f0550d15072ddf34956a248279ee9aeaff0fba3fa0f77d8f1a
  Built here, unmodified; MSVC Release, shared; WITH_LIBDE265=ON, plug-ins off, every other codec off.

libde265 1.1.3 - libde265.dll   Upstream: https://github.com/strukturag/libde265   Licence: LGPL-3.0 - LGPL-3.0.txt
  Source: https://github.com/strukturag/libde265/releases/download/v1.1.3/libde265-1.1.3.tar.gz
    SHA-256: 554228bd17788c99a7e63b37ab5634722190e6e2bf60c1dcb01cef328e133905
  Built here, unmodified; MSVC Release, shared; ENABLE_ENCODER=OFF, ENABLE_SDL=OFF.

OpenJPEG (master 402ef5862195, reports 2.5.4) - openjp2.dll   BSD-2-Clause - openjpeg-LICENSE.txt
  https://github.com/uclouvain/openjpeg ; built here, unmodified, from
  https://github.com/uclouvain/openjpeg/archive/402ef5862195b177ea0a7788f2a6ef2804e62285.tar.gz

libwebp 1.6.0 - libwebp.dll libsharpyuv.dll (built here, nmake release-dynamic)
  https://chromium.googlesource.com/webm/libwebp   BSD-3-Clause - libwebp-COPYING.txt
  (the patent grant is the PATENTS file of libwebp 1.6.0 at the same address)

libavif 1.4.2 - libavif-16.dll   https://github.com/AOMediaCodec/libavif   BSD-2-Clause - libavif-LICENSE.txt
dav1d 1.5.4 - libdav1d-7.dll   https://code.videolan.org/videolan/dav1d   BSD-2-Clause - dav1d-COPYING.txt, dav1d-PATENTS.txt
libaom 3.15.1 - libaom.dll   https://aomedia.googlesource.com/aom   BSD-2-Clause + AOM Patent License - aom-LICENSE.txt, aom-PATENTS.txt
libyuv 1922 (deeb764bb) - libyuv.dll   https://chromium.googlesource.com/libyuv/libyuv   BSD-3-Clause - libyuv-LICENSE.txt
libjpeg-turbo 3.0.1 - libjpeg-8.dll   https://libjpeg-turbo.org   IJG + BSD-3-Clause + Zlib - libjpeg-turbo-LICENSE.md, libjpeg-turbo-README.ijg.txt
  This software is based in part on the work of the Independent JPEG Group.
  (the binaries above except heif / libde265 / openjp2 / libwebp / libsharpyuv / libavif: MSYS2 packages mingw-w64-x86_64-<name>,
   unmodified; their sources: https://repo.msys2.org/mingw/sources/)

libass 0.17.5 - libass-9.dll (ASS / SSA subtitles, F71)   https://github.com/libass/libass   ISC - libass-COPYING.txt
  Binary: MSYS2 mingw-w64-x86_64-libass 0.17.5-1, unmodified (fetched with tools/msys2_fetch.py, signature checked). Its libraries, the same way
  (MSYS2 mingw-w64-x86_64-<name>, unmodified; sources https://repo.msys2.org/mingw/sources/):
  libunibreak 7.0 - libunibreak-7.dll - zlib-style - libunibreak-LICENCE.txt
  GNU FriBidi 1.0.17 - libfribidi-0.dll - LGPL-2.1-or-later - fribidi-COPYING.txt
  FreeType 2.15.0 - libfreetype-6.dll - FreeType License (FTL) - freetype-FTL.txt
  HarfBuzz 14.6.0 - libharfbuzz-0.dll - MIT - harfbuzz-COPYING.txt
  Fontconfig 2.18.3 - libfontconfig-1.dll - MIT-style - fontconfig-COPYING.txt
  expat 2.9.0 - libexpat-1.dll - MIT - expat-COPYING.txt
  libiconv 1.19 - libiconv-2.dll - LGPL-2.1-or-later - libiconv-COPYING.LIB.txt
  gettext-runtime 1.0 (libintl) - libintl-8.dll - LGPL-2.1-or-later - gettext-runtime-COPYING.LIB.txt
  GLib 2.90.1 - libglib-2.0-0.dll - LGPL-2.1-or-later - glib2-COPYING.txt
  PCRE2 10.49 - libpcre2-8-0.dll - BSD-3-Clause - pcre2-LICENCE.md
  Graphite2 1.3.15 - libgraphite2.dll - LGPL-2.1-or-later (or MPL-2.0, GPL-2.0-or-later) - graphite2-COPYING.txt
  Brotli 1.2.0 - libbrotlicommon.dll libbrotlidec.dll - MIT - brotli-LICENSE.txt
  bzip2 1.0.8 - libbz2-1.dll - bzip2 licence (BSD-style) - bzip2-LICENSE.txt
  libpng 1.6.59 - libpng16-16.dll - libpng licence - libpng-LICENSE.txt
  zlib 1.3.2 - zlib1.dll - zlib licence - zlib-LICENSE.txt
  The LGPL libraries are separate DLLs that Poli View loads at run time; replacing one with another build of the same library works.

jxl-oxide 0.12.6 - poliview_jxl.dll   https://github.com/tirr-c/jxl-oxide   MIT or Apache-2.0 - JXL-OXIDE-LICENCE.txt
  Built here, unmodified; Rust 1.98.1 cdylib, release with LTO - tools/build_jxl_dll.ps1.

resvg 0.45.1 - poliview_svg.dll   https://github.com/linebender/resvg   MIT or Apache-2.0 - SVG-CRATES-LICENCE.txt, Apache-2.0.txt
  Built here, unmodified, with usvg, tiny-skia (BSD-3-Clause), fontdb, rustybuzz and their dependencies (all MIT / Apache-2.0 / BSD / Zlib, see SVG-CRATES-LICENCE.txt); cdylib, release with LTO - tools/build_svg_dll.ps1.

pdfium 159.0.8138.0 - pdfium.dll   https://pdfium.googlesource.com/pdfium (binaries: https://github.com/bblanchon/pdfium-binaries, chromium/8138, win-x64)   BSD-3-Clause / Apache-2.0 - PDFIUM-LICENCE.txt, Apache-2.0.txt
  Unmodified; no V8 / XFA. Draws the pages of a PDF; nothing in a PDF is run.

pdfium-render 0.9.5 - poliview_pdf.dll   https://github.com/ajrcarey/pdfium-render   MIT or Apache-2.0 - PDFIUM-RENDER-LICENCE.txt, Apache-2.0.txt
  Built here, unmodified; Rust cdylib, release with LTO - tools/build_pdf_dll.ps1.

png 0.17.16 - poliview_png.dll   https://github.com/image-rs/image-png   MIT or Apache-2.0 - PNG-CRATE-LICENCE.txt, Apache-2.0.txt
  Built here, unmodified, with its Rust dependencies (fdeflate, crc32fast, flate2, miniz_oxide, simd-adler32, adler2, bitflags, cfg-if); cdylib, release with LTO - tools/build_png_dll.ps1.

Rust standard library - poliview_core.dll   https://github.com/rust-lang/rust   MIT or Apache-2.0 - Apache-2.0.txt
  poliview_core.dll is Poli View's own code (tools/poliview_core, no third-party crate): the natural file-name order. Built here with Rust 1.100.0 (the standard library is linked in); cdylib, release with LTO - tools/build_core_dll.ps1.

windows-sys 0.59 - poliview_jellyfin.dll   https://github.com/microsoft/windows-rs   MIT or Apache-2.0 - Apache-2.0.txt
  poliview_jellyfin.dll is Poli View's own code (crates/poliview_jellyfin, crates/pv_jellyfin, crates/pv_winhttp, crates/pv_download): the Jellyfin window and its calls to the server over WinHTTP. Its only third-party crates are Microsoft's Windows bindings (windows-sys, windows-targets), unmodified. Rust 1.100.0 (the standard library is linked in); cdylib, release with LTO - tools/rust_remote.ps1 -Crate poliview_jellyfin -Build -Fetch.

Rust standard library - pv_media.dll     https://github.com/rust-lang/rust   MIT or Apache-2.0 - Apache-2.0.txt
  pv_media.dll is Poli View's own code (tools/pv_media, tools/pv_media_core, tools/pv_ffmpeg, no third-party crate): the media engine (demux, decode, picture clock, sound card). FFmpeg is loaded at run time from the FFmpeg DLLs of the package, not linked. Built here with Rust 1.100.0 (the standard library is linked in); cdylib, release with LTO - tools/build_media_dll.ps1.

Rust standard library - poliview_gfx.dll    https://github.com/rust-lang/rust   MIT or Apache-2.0 - Apache-2.0.txt
  poliview_gfx.dll is Poli View's own code (tools/poliview_gfx, no third-party crate): the pixel kernels, the float-plane resampler first (G4). Built here with Rust 1.100.0 (the standard library is linked in); cdylib, release with LTO - tools/rust_remote.ps1 -Crate poliview_gfx -Portable -Build -Fetch.

image-webp 0.2.4 - poliview_img.dll   https://github.com/image-rs/image-webp   MIT or Apache-2.0 - IMG-CRATES-LICENCE.txt, Apache-2.0.txt
  Built here, unmodified, with its Rust dependencies (byteorder-lite, quick-error); decodes lossless (VP8L) WebP only, lossy WebP stays libwebp. The same DLL holds Poli View's own GIF decoder (tools/poliview_img, G5b: a port of the VCL's, no crate). Rust 1.100.0 (the standard library is linked in, see above); cdylib, release with LTO - tools/rust_remote.ps1 -Crate poliview_img -Portable -Build -Fetch.

ONNX Runtime 1.31.1 - onnxruntime.dll   https://github.com/microsoft/onnxruntime (release win-x64 CPU)   MIT - ONNXRUNTIME-LICENSE.txt, ONNXRUNTIME-ThirdPartyNotices.txt
  Microsoft's binary, unmodified. Runs the text reader's models; loaded at run time by poliview_ocr.dll.

oar-ocr 0.10.2, ort 2.0.0-rc.13 - poliview_ocr.dll   https://github.com/GreatV/oar-ocr, https://github.com/pykeio/ort   Apache-2.0 / MIT or Apache-2.0 - Apache-2.0.txt, OCR-CRATES-LICENCE.txt
  Built here, unmodified, with their Rust dependencies (the list is in OCR-CRATES-LICENCE.txt); cdylib, release with LTO - tools/build_ocr_dll.ps1.

PP-OCRv6 small models (text detector, recogniser, dictionary) - the dictionary in dll\ocr\ (ppocrv6_dict.txt); the two models (ppocrv6_small_det.onnx, ppocrv6_small_rec.onnx) are downloaded into models\ocr\ on first use, not in the release zip   https://github.com/PaddlePaddle/PaddleOCR   Apache-2.0 - Apache-2.0.txt
  PaddleOCR (c) PaddlePaddle Authors, Apache License 2.0; ONNX files used unmodified (downloaded from https://huggingface.co/PaddlePaddle, pinned by revision, size and SHA-256).

ort 2.0.0-rc.13, tokenizers 0.23 and 88 more crates - poliview_translate.dll (the subtitle translator, TR2-TR4)   https://github.com/pykeio/ort, https://github.com/huggingface/tokenizers   MIT or Apache-2.0 / Apache-2.0 - Apache-2.0.txt, TRANSLATE-CRATES-LICENCE.txt
  Built here, unmodified, with their Rust dependencies (the list is in TRANSLATE-CRATES-LICENCE.txt); cdylib, release with LTO - tools/build_translate_dll.ps1. It loads the same onnxruntime.dll as the text reader. The rest of the DLL (the pipeline, the engines, the form) is Poli View's own code.

Opus-MT en-sh translation model (Helsinki-NLP) - models\translate\ (downloaded on first use, not in the release zip)   https://huggingface.co/Helsinki-NLP/opus-mt-en-sh   CC-BY 4.0
  (c) Language Technology Research Group at the University of Helsinki, trained on OPUS data; licence https://creativecommons.org/licenses/by/4.0/. Changed: converted to ONNX and int8-quantised, the tokenizer rebuilt (tools/translate_convert); the converted files are hosted on Poli View's releases page (tag models-opus-en-sh-1, github.com/milika/PoliViewPublic). Poli View translations carry the first line "Translated by Poli View (Opus-MT en-sh)".

NLLB-200 distilled 600M translation model (Meta AI) - models\translate\ (an optional download from Hugging Face, Xenova/nllb-200-distilled-600M, int8 ONNX; not in the release zip)   https://github.com/facebookresearch/fairseq/tree/nllb   CC-BY-NC 4.0
  (c) Meta Platforms, Inc.; licence https://creativecommons.org/licenses/by-nc/4.0/ - non-commercial use only. Poli View is free and non-commercial; the form shows this licence before the model is downloaded. Files used unmodified from the Hugging Face conversion.

GCC 15.2.0 runtime - libgcc_s_seh-1.dll libstdc++-6.dll   https://gcc.gnu.org
  GPL-3.0-or-later WITH GCC Runtime Library Exception 3.1 - GPL-3.0.txt, gcc-runtime-COPYING.RUNTIME.txt
  Binary: MSYS2 mingw-w64-x86_64-gcc-libs 15.2.0-13, unmodified.
  Source: https://repo.msys2.org/mingw/sources/mingw-w64-gcc-15.2.0-13.src.tar.zst
mingw-w64 winpthreads 14.0.0.r1.gbd663f0e1 - libwinpthread-1.dll   https://www.mingw-w64.org
  MIT and BSD-style - winpthreads-COPYING.txt (MSYS2 mingw-w64-x86_64-libwinpthread, unmodified)

MediaInfoLib 26.05 - MediaInfo.dll   https://mediaarea.net   BSD-2-Clause - MediaInfoLib-LICENSE.txt, MediaInfoLib-License.html
  Binary: MediaArea's MediaInfo_DLL_26.05_Windows_x64_WithoutInstaller.zip, unmodified.

Microsoft Visual C++ runtime 14.51.36247.0 - vcruntime140.dll vcruntime140_1.dll msvcp140.dll msvcp140_1.dll
  Microsoft Corporation; the redistributable's own files, unmodified (Authenticode signed by Microsoft).
  Used under Microsoft's terms for redistributable code of the Visual C++ runtime:
  https://visualstudio.microsoft.com/license-terms/   (no licence text of Microsoft's is copied here)

PoliView.exe (2.0.0 and newer) is Poli View's own code in Rust 1.100.0 (the standard library is linked in, MIT or Apache-2.0 - Apache-2.0.txt),
with these crates, unmodified:
  image-webp 0.2.4 with byteorder-lite and quick-error - MIT or Apache-2.0 - IMG-CRATES-LICENCE.txt, Apache-2.0.txt
  windows-sys, windows-targets - Microsoft - MIT or Apache-2.0 - Apache-2.0.txt
  Fluent UI System Icons (the toolbar and menu pictures) - Microsoft - MIT - FLUENT-ICONS-LICENSE.txt - https://github.com/microsoft/fluentui-system-icons

Only in the versions up to 1.132.7, compiled into PoliView.exe / PoliViewThumbs.dll (source code, unmodified):
  Image32 4.9 incl. Clipper2 - Angus Johnson - Boost-1.0 - Boost-1.0.txt - https://github.com/AngusJohnson/Image32
  SVGIconImageList 4.4.8 (SVGInterfaces, Image32SVGFactory) - Ethea - Apache-2.0 - Apache-2.0.txt
    https://github.com/EtheaDev/SVGIconImageList
  SynGdiPlus 1.18 - Arnaud Bouchez / Synopse - MPL-1.1 (chosen of MPL/GPL/LGPL) - MPL-1.1.txt
    https://github.com/synopse/mORMot
  dglOpenGL - DGL OpenGL Portteam - MPL-2.0 - MPL-2.0.txt - https://github.com/SaschaWillems/dglOpenGL
  JEDI Code Library 2.8 / JEDI VCL - MPL-1.1 - MPL-1.1.txt, JVCL-license.htm
    https://github.com/project-jedi/jcl (10b92737050d), https://github.com/project-jedi/jvcl (b045b99e132c)
  CCR Exif 1.5.1 - Chris Rolliston - MPL-1.1 - MPL-1.1.txt - source: the CCR Exif 1.5.1 package (delphifoundations.com)
  DelphiDX12 headers - CMC Development Team / N. Sonnleitner - Apache-2.0 - Apache-2.0.txt - https://github.com/CMCHTPC/DelphiDX12
  FFmpeg Delphi/Pascal headers (FFmpeg 8.1) - DelphiFFmpeg.com - FFmpeg-Pascal-headers-LICENSE.txt; the translated
    FFmpeg headers are LGPL-2.1 - LGPL-2.1.txt - http://www.delphiffmpeg.com/headers/
  MediaInfoDLL.pas - MediaArea - BSD-2-Clause (see MediaInfo.dll above)
  TImageLabelButton 0.95 - MIT - TImageLabelButton-LICENSE.txt - https://github.com/ange007/TImageLabelButton
  Fluent UI System Icons (24 px regular and filled SVGs; the toolbar and menu pictures) - Microsoft - MIT - FLUENT-ICONS-LICENSE.txt - https://github.com/microsoft/fluentui-system-icons
  Delphi RTL/VCL - Embarcadero (redistributable); includes zlib and IJG JPEG code (see the IJG line above).
```

## Licence texts

- [aom-LICENSE.txt](licences/aom-LICENSE.txt)
- [aom-PATENTS.txt](licences/aom-PATENTS.txt)
- [Apache-2.0.txt](licences/Apache-2.0.txt)
- [Boost-1.0.txt](licences/Boost-1.0.txt)
- [brotli-LICENSE.txt](licences/brotli-LICENSE.txt)
- [bzip2-LICENSE.txt](licences/bzip2-LICENSE.txt)
- [dav1d-COPYING.txt](licences/dav1d-COPYING.txt)
- [dav1d-PATENTS.txt](licences/dav1d-PATENTS.txt)
- [expat-COPYING.txt](licences/expat-COPYING.txt)
- [FFmpeg-Pascal-headers-LICENSE.txt](licences/FFmpeg-Pascal-headers-LICENSE.txt)
- [FLUENT-ICONS-LICENSE.txt](licences/FLUENT-ICONS-LICENSE.txt)
- [fontconfig-COPYING.txt](licences/fontconfig-COPYING.txt)
- [freetype-FTL.txt](licences/freetype-FTL.txt)
- [fribidi-COPYING.txt](licences/fribidi-COPYING.txt)
- [gcc-runtime-COPYING.RUNTIME.txt](licences/gcc-runtime-COPYING.RUNTIME.txt)
- [gettext-runtime-COPYING.LIB.txt](licences/gettext-runtime-COPYING.LIB.txt)
- [glib2-COPYING.txt](licences/glib2-COPYING.txt)
- [GPL-3.0.txt](licences/GPL-3.0.txt)
- [graphite2-COPYING.txt](licences/graphite2-COPYING.txt)
- [harfbuzz-COPYING.txt](licences/harfbuzz-COPYING.txt)
- [IMG-CRATES-LICENCE.txt](licences/IMG-CRATES-LICENCE.txt)
- [JVCL-license.htm](licences/JVCL-license.htm)
- [JXL-OXIDE-LICENCE.txt](licences/JXL-OXIDE-LICENCE.txt)
- [LGPL-2.1.txt](licences/LGPL-2.1.txt)
- [LGPL-3.0.txt](licences/LGPL-3.0.txt)
- [libass-COPYING.txt](licences/libass-COPYING.txt)
- [libavif-LICENSE.txt](licences/libavif-LICENSE.txt)
- [libiconv-COPYING.LIB.txt](licences/libiconv-COPYING.LIB.txt)
- [libjpeg-turbo-LICENSE.md](licences/libjpeg-turbo-LICENSE.md)
- [libjpeg-turbo-README.ijg.txt](licences/libjpeg-turbo-README.ijg.txt)
- [libpng-LICENSE.txt](licences/libpng-LICENSE.txt)
- [libunibreak-LICENCE.txt](licences/libunibreak-LICENCE.txt)
- [libwebp-COPYING.txt](licences/libwebp-COPYING.txt)
- [libyuv-LICENSE.txt](licences/libyuv-LICENSE.txt)
- [MediaInfoLib-License.html](licences/MediaInfoLib-License.html)
- [MediaInfoLib-LICENSE.txt](licences/MediaInfoLib-LICENSE.txt)
- [MPL-1.1.txt](licences/MPL-1.1.txt)
- [MPL-2.0.txt](licences/MPL-2.0.txt)
- [OCR-CRATES-LICENCE.txt](licences/OCR-CRATES-LICENCE.txt)
- [ONNXRUNTIME-LICENSE.txt](licences/ONNXRUNTIME-LICENSE.txt)
- [ONNXRUNTIME-ThirdPartyNotices.txt](licences/ONNXRUNTIME-ThirdPartyNotices.txt)
- [openjpeg-LICENSE.txt](licences/openjpeg-LICENSE.txt)
- [pcre2-LICENCE.md](licences/pcre2-LICENCE.md)
- [PDFIUM-LICENCE.txt](licences/PDFIUM-LICENCE.txt)
- [PDFIUM-RENDER-LICENCE.txt](licences/PDFIUM-RENDER-LICENCE.txt)
- [PNG-CRATE-LICENCE.txt](licences/PNG-CRATE-LICENCE.txt)
- [SVG-CRATES-LICENCE.txt](licences/SVG-CRATES-LICENCE.txt)
- [TImageLabelButton-LICENSE.txt](licences/TImageLabelButton-LICENSE.txt)
- [TRANSLATE-CRATES-LICENCE.txt](licences/TRANSLATE-CRATES-LICENCE.txt)
- [winpthreads-COPYING.txt](licences/winpthreads-COPYING.txt)
- [zlib-LICENSE.txt](licences/zlib-LICENSE.txt)
