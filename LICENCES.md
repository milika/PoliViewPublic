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

jxl-oxide - poliview_jxl.dll   https://github.com/tirr-c/jxl-oxide   MIT or Apache-2.0 - RUST-CRATES-LICENCE.txt
  Built here, unmodified; Rust cdylib, release with LTO.

resvg - poliview_svg.dll   https://github.com/linebender/resvg   MIT or Apache-2.0 - RUST-CRATES-LICENCE.txt
  Built here, unmodified; Rust cdylib, release with LTO.

pdfium 159.0.8138.0 - pdfium.dll   https://pdfium.googlesource.com/pdfium (binaries: https://github.com/bblanchon/pdfium-binaries, chromium/8138, win-x64)   BSD-3-Clause / Apache-2.0 - PDFIUM-LICENCE.txt, Apache-2.0.txt
  Unmodified; no V8 / XFA. Draws the pages of a PDF; nothing in a PDF is run.

pdfium-render - poliview_pdf.dll   https://github.com/ajrcarey/pdfium-render   MIT or Apache-2.0 - RUST-CRATES-LICENCE.txt
  Built here, unmodified; Rust cdylib, release with LTO.

png - poliview_png.dll   https://github.com/image-rs/image-png   MIT or Apache-2.0 - RUST-CRATES-LICENCE.txt
  Built here, unmodified; Rust cdylib, release with LTO.

Rust standard library - PoliView.exe and Poli View's other Rust programs and DLLs   https://github.com/rust-lang/rust   MIT or Apache-2.0 - Apache-2.0.txt
  Built here with Rust 1.100.0; the standard library is linked in.

poliview_jellyfin.dll - Poli View's own code: the Jellyfin window and its calls to the server over WinHTTP. Its third-party crates are
  in the list of Rust libraries below.

ONNX Runtime 1.31.1 - onnxruntime.dll   https://github.com/microsoft/onnxruntime (release win-x64 CPU)   MIT - ONNXRUNTIME-LICENSE.txt, ONNXRUNTIME-ThirdPartyNotices.txt
  Microsoft's binary, unmodified. Runs the text reader's models; loaded at run time by poliview_ocr.dll.

oar-ocr, ort - poliview_ocr.dll   https://github.com/GreatV/oar-ocr, https://github.com/pykeio/ort   Apache-2.0 / MIT or Apache-2.0 - RUST-CRATES-LICENCE.txt, Apache-2.0.txt
  Built here, unmodified; Rust cdylib, release with LTO.

PP-OCRv6 small models (text detector, recogniser, dictionary) - the dictionary in dll\ocr\ (ppocrv6_dict.txt); the two models (ppocrv6_small_det.onnx, ppocrv6_small_rec.onnx) are downloaded into models\ocr\ on first use, not in the release zip   https://github.com/PaddlePaddle/PaddleOCR   Apache-2.0 - Apache-2.0.txt
  PaddleOCR (c) PaddlePaddle Authors, Apache License 2.0; ONNX files used unmodified (downloaded from https://huggingface.co/PaddlePaddle, pinned by revision, size and SHA-256).

ort, tokenizers - poliview_translate.dll   https://github.com/pykeio/ort, https://github.com/huggingface/tokenizers   MIT or Apache-2.0 / Apache-2.0 - RUST-CRATES-LICENCE.txt, Apache-2.0.txt
  Built here, unmodified; Rust cdylib, release with LTO. It loads the same onnxruntime.dll as the text reader. The rest of the DLL (the
  pipeline, the engines, the form) is Poli View's own code.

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

pvshim.dll, PoliViewThumbs.dll, PoliViewPreview.dll, PoliViewSaver.scr, PoliViewListerHost.exe, PoliViewLister.wlx, PoliViewLister.wlx64
  Poli View's own Rust code; their third-party crates, where there are any, are in the list of Rust libraries below.

Compiled into PoliView.exe as pictures:
  Noto Sans Regular and SemiBold (embedded PoliViewTV text subsets) - The Noto Project Authors - SIL OFL 1.1 - OFL-1.1-NotoSans.txt
    https://github.com/notofonts/latin-greek-cyrillic/releases/tag/NotoSans-v2.015
  Fluent UI System Icons (24 px regular and filled; the toolbar and menu pictures) - Microsoft - MIT - FLUENT-ICONS-LICENSE.txt
    https://github.com/microsoft/fluentui-system-icons

Rust libraries compiled into Poli View's own programs and DLLs
==============================================================
Written by tools/rust_licences.py from what cargo links for Windows. Used unmodified; the licence texts and copyright notices
of all of them are in RUST-CRATES-LICENCE.txt. Source of each: crates.io, at the version named, and the address given.

PoliView.exe (6): byteorder-lite 0.1.0, image-webp 0.2.4, quick-error 2.0.1, windows-sys 0.59.0, windows-targets 0.52.6, windows_x86_64_msvc 0.52.6

PoliViewTV.exe (42): bitflags 2.13.2, bytemuck 1.25.2, byteorder-lite 0.1.0, core_maths 0.1.1, cosmic-text 0.19.0, font-types 0.11.3, font-types 0.12.7, fontdb 0.23.0, glow 0.18.0, harfrust 0.5.2, hashbrown 0.17.2, image-webp 0.2.4, libm 0.2.16, linebender_resource_handle 0.1.1, log 0.4.35, once_cell 1.21.4, quick-error 2.0.1, rangemap 1.10.0, read-fonts 0.37.0, read-fonts 0.47.0, rustc-hash 2.1.5, self_cell 1.3.0, skrifa 0.40.0, skrifa 0.50.0, slotmap 1.1.1, smallvec 1.16.7, smol_str 0.3.7, stable_deref_trait 1.2.1, swash 0.2.11, tinyvec 1.13.3, ttf-parser 0.25.1, unicode-bidi 0.3.18, unicode-linebreak 0.1.5, unicode-script 0.5.9, unicode-segmentation 1.14.0, windows-sys 0.59.0, windows-targets 0.52.6, windows_x86_64_msvc 0.52.6, yazi 0.2.2, yoke 0.8.4, zeno 0.3.3, zerofrom 0.1.8

PoliViewThumbs.dll (3): byteorder-lite 0.1.0, image-webp 0.2.4, quick-error 2.0.1

PoliViewPreview.dll (3): byteorder-lite 0.1.0, image-webp 0.2.4, quick-error 2.0.1

PoliViewListerHost.exe (3): byteorder-lite 0.1.0, image-webp 0.2.4, quick-error 2.0.1

PoliViewSaver.scr (3): byteorder-lite 0.1.0, image-webp 0.2.4, quick-error 2.0.1

poliview_jellyfin.dll (3): windows-sys 0.59.0, windows-targets 0.52.6, windows_x86_64_msvc 0.52.6

PoliViewLister.wlx64 (3): windows-sys 0.59.0, windows-targets 0.52.6, windows_x86_64_msvc 0.52.6

PoliViewLister.wlx (3): windows-sys 0.59.0, windows-targets 0.52.6, windows_i686_msvc 0.52.6

poliview_jxl.dll (27): alloc-no-stdlib 2.0.4, alloc-stdlib 0.2.4, brotli-decompressor 5.0.3, bytemuck 1.25.2, crossbeam-deque 0.8.8, crossbeam-epoch 0.9.21, crossbeam-utils 0.8.23, either 1.19.0, jxl-bitstream 1.1.0, jxl-coding 1.0.1, jxl-color 0.11.0, jxl-frame 0.13.3, jxl-grid 0.6.2, jxl-image 0.13.0, jxl-jbr 0.2.1, jxl-modular 0.11.3, jxl-oxide 0.12.6, jxl-oxide-common 1.0.0, jxl-render 0.12.4, jxl-threadpool 1.0.0, jxl-vardct 0.11.1, once_cell 1.21.4, pin-project-lite 0.2.17, rayon 1.12.0, rayon-core 1.13.0, tracing 0.1.44, tracing-core 0.1.36

poliview_ocr.dll (169): ab_glyph 0.2.32, ab_glyph_rasterizer 0.1.10, adler2 2.0.1, ahash 0.8.12, aho-corasick 1.1.5, aligned 0.4.3, aligned-vec 0.6.4, anyhow 1.0.104, approx 0.5.1, arrayvec 0.7.8, as-slice 0.2.1, av-scenechange 0.14.1, av1-grain 0.2.5, avif-serialize 0.8.9, base64 0.13.1, bit_field 0.10.3, bitflags 2.13.2, bitstream-io 4.10.0, bytemuck 1.25.2, byteorder-lite 0.1.0, castaway 0.2.4, cfg-if 1.0.5, chacha20 0.10.2, clipper2-rust 1.2.0, color_quant 1.1.0, compact_str 0.9.1, console 0.16.6, cpufeatures 0.3.1, crc32fast 1.5.5, crossbeam-deque 0.8.8, crossbeam-epoch 0.9.21, crossbeam-utils 0.8.23, daachorse 3.0.3, dary_heap 0.3.9, derive_builder 0.20.2, either 1.19.0, encode_unicode 1.0.0, equator 0.4.2, equivalent 1.0.3, esaxx-rs 0.1.10, exr 1.74.3, fax 0.2.7, fdeflate 0.3.7, flate2 1.1.11, getrandom 0.3.4, getrandom 0.4.3, gif 0.14.2, half 2.7.1, hashbrown 0.17.1, image 0.25.10, image-webp 0.2.4, imageproc 0.27.0, imgref 1.12.3, indexmap 2.14.2, indicatif 0.18.6, itertools 0.14.0, itertools 0.15.0, itoa 1.0.19, lebe 0.5.3, libc 0.2.191, libloading 0.9.0, libm 0.2.16, log 0.4.35, loop9 0.1.5, macro_rules_attribute 0.2.3, matrixmultiply 0.3.11, maybe-rayon 0.1.1, memchr 2.8.3, minimal-lexical 0.2.1, miniz_oxide 0.8.9, miniz_oxide 0.9.1, monostate 0.1.18, moxcms 0.8.1, multiversion 0.8.1, multiversion 0.9.2, nalgebra 0.35.0, ndarray 0.17.2, new_debug_unreachable 1.0.6, no_std_io2 0.9.4, nom 7.1.3, nom 8.0.0, num 0.4.3, num-bigint 0.4.8, num-complex 0.4.6, num-integer 0.1.47, num-iter 0.1.46, num-rational 0.4.2, num-traits 0.2.19, oar-ocr 0.10.2, oar-ocr-core 0.10.2, once_cell 1.21.4, onig 6.5.3, onig_sys 69.9.3, ort 2.0.0-rc.13, ort-sys 2.0.0-rc.13, owned_ttf_parser 0.25.1, pin-project-lite 0.2.17, png 0.18.1, portable-atomic 1.15.0, ppv-lite86 0.2.21, primal-check 0.3.4, profiling 1.0.18, pxfm 0.1.30, qoi 0.4.1, quick-error 2.0.1, rand 0.10.3, rand 0.9.5, rand_chacha 0.9.0, rand_core 0.10.1, rand_core 0.9.5, rand_distr 0.6.0, rav1e 0.8.1, ravif 0.13.0, rawpointer 0.2.1, rayon 1.12.0, rayon-cond 0.4.0, rayon-core 1.13.0, regex 1.13.1, regex-automata 0.4.18, regex-syntax 0.8.11, rgb 0.8.53, rustdct 0.7.1, rustfft 6.4.1, ryu 1.0.23, safe_arch 1.2.0, serde 1.0.229, serde_core 1.0.229, serde_json 1.0.154, simba 0.10.2, simd-adler32 0.3.10, smallvec 1.16.5, spm_precompiled 0.1.4, stable_deref_trait 1.2.1, static_assertions 1.1.0, strength_reduce 0.2.4, target-features 0.1.6, thiserror 2.0.21, tiff 0.11.3, tinyvec 1.13.3, tokenizers 0.23.2, tracing 0.1.44, tracing-core 0.1.36, transpose 0.2.3, ttf-parser 0.25.1, typed-path 0.12.4, typenum 1.20.1, unicode-bidi 0.3.18, unicode-normalization 0.1.26, unicode-normalization-alignments 0.1.12, unicode-properties 0.1.5, unicode-segmentation 1.13.3, unicode-width 0.2.3, unicode_categories 0.1.1, unit-prefix 0.5.2, v_frame 0.3.9, weezl 0.1.12, wide 1.7.1, windows-link 0.2.1, windows-sys 0.59.0, windows-sys 0.61.2, windows-targets 0.52.6, windows_x86_64_msvc 0.52.6, y4m 0.8.0, zerocopy 0.8.63, zip 8.6.0, zmij 1.0.23, zune-core 0.5.3, zune-inflate 0.2.54, zune-jpeg 0.5.15

poliview_pdf.dll (17): bitflags 2.13.2, bytemuck 1.25.2, byteorder 1.5.0, bytes 1.12.1, chrono 0.4.45, either 1.19.0, itertools 0.15.0, libloading 0.9.0, log 0.4.35, maybe-owned 0.3.4, num-traits 0.2.19, once_cell 1.21.4, pdfium-render 0.9.5, piston-float 1.0.1, utf16string 0.2.0, vecmath 1.0.0, windows-link 0.2.1

poliview_png.dll (10): adler2 2.0.1, bitflags 1.3.2, cfg-if 1.0.5, crc32fast 1.5.4, fdeflate 0.3.7, flate2 1.1.10, miniz_oxide 0.8.9, miniz_oxide 0.9.1, png 0.17.16, simd-adler32 0.3.10

poliview_svg.dll (54): adler2 2.0.1, arrayref 0.3.9, arrayvec 0.7.8, base64 0.22.1, bitflags 1.3.2, bitflags 2.13.2, bytemuck 1.25.2, byteorder-lite 0.1.0, cfg-if 1.0.5, color_quant 1.1.0, core_maths 0.1.1, crc32fast 1.5.4, data-url 0.3.2, fdeflate 0.3.7, flate2 1.1.10, float-cmp 0.9.0, fontdb 0.23.0, gif 0.13.3, image-webp 0.2.4, imagesize 0.13.0, kurbo 0.11.3, libm 0.2.16, log 0.4.35, miniz_oxide 0.8.9, miniz_oxide 0.9.1, pico-args 0.5.0, png 0.17.16, quick-error 2.0.1, resvg 0.45.1, rgb 0.8.53, roxmltree 0.20.0, rustybuzz 0.20.1, simd-adler32 0.3.10, simplecss 0.2.2, siphasher 1.0.4, slotmap 1.1.1, smallvec 1.16.4, strict-num 0.1.1, svgtypes 0.15.3, tiny-skia 0.11.4, tiny-skia-path 0.11.4, tinyvec 1.13.3, ttf-parser 0.25.1, unicode-bidi 0.3.18, unicode-bidi-mirroring 0.4.0, unicode-ccc 0.4.0, unicode-properties 0.1.5, unicode-script 0.5.9, unicode-vo 0.1.0, usvg 0.45.1, weezl 0.1.12, xmlwriter 0.1.0, zune-core 0.4.12, zune-jpeg 0.4.21

poliview_translate.dll (59): ahash 0.8.14, aho-corasick 1.1.5, base64 0.13.1, bit-set 0.8.0, bit-vec 0.8.0, castaway 0.2.4, cfg-if 1.0.5, compact_str 0.9.1, crossbeam-deque 0.8.8, crossbeam-epoch 0.9.21, crossbeam-utils 0.8.23, daachorse 3.0.3, dary_heap 0.3.9, derive_builder 0.20.2, either 1.19.0, esaxx-rs 0.1.10, fancy-regex 0.17.0, getrandom 0.3.4, getrandom 0.4.3, itertools 0.14.0, itoa 1.0.19, libloading 0.9.1, log 0.4.35, macro_rules_attribute 0.2.3, memchr 2.8.3, minimal-lexical 0.2.1, monostate 0.1.18, nom 7.1.3, once_cell 1.21.4, ort 2.0.0-rc.13, ort-sys 2.0.0-rc.13, ppv-lite86 0.2.21, rand 0.9.5, rand_chacha 0.9.0, rand_core 0.9.5, rayon 1.12.0, rayon-cond 0.4.0, rayon-core 1.13.0, regex 1.13.2, regex-automata 0.4.19, regex-syntax 0.8.12, ryu 1.0.23, serde 1.0.229, serde_core 1.0.229, serde_json 1.0.154, smallvec 1.16.6, spm_precompiled 0.1.4, static_assertions 1.1.0, thiserror 2.0.21, tokenizers 0.23.2, unicode-normalization-alignments 0.1.12, unicode-segmentation 1.13.3, unicode_categories 0.1.1, windows-link 0.2.1, windows-sys 0.59.0, windows-targets 0.52.6, windows_x86_64_msvc 0.52.6, zerocopy 0.8.66, zmij 1.0.23

pvshim.dll: no third-party crates

The 260 crates:
  ab_glyph 0.2.32 - Apache-2.0 - https://github.com/alexheretic/ab-glyph
  ab_glyph_rasterizer 0.1.10 - Apache-2.0 - https://github.com/alexheretic/ab-glyph
  adler2 2.0.1 - 0BSD OR MIT OR Apache-2.0 - https://github.com/oyvindln/adler2
  ahash 0.8.12 - MIT OR Apache-2.0 - https://github.com/tkaitchuck/ahash
  ahash 0.8.14 - MIT OR Apache-2.0 - https://github.com/tkaitchuck/ahash
  aho-corasick 1.1.5 - Unlicense OR MIT - https://github.com/BurntSushi/aho-corasick
  aligned 0.4.3 - MIT OR Apache-2.0 - https://github.com/rust-embedded-community/aligned
  aligned-vec 0.6.4 - MIT - https://github.com/sarah-ek/aligned-vec/
  alloc-no-stdlib 2.0.4 - BSD-3-Clause - https://github.com/dropbox/rust-alloc-no-stdlib
  alloc-stdlib 0.2.4 - BSD-3-Clause - https://github.com/dropbox/rust-alloc-no-stdlib
  anyhow 1.0.104 - MIT OR Apache-2.0 - https://github.com/dtolnay/anyhow
  approx 0.5.1 - Apache-2.0 - https://github.com/brendanzab/approx
  arrayref 0.3.9 - BSD-2-Clause - https://github.com/droundy/arrayref
  arrayvec 0.7.8 - MIT OR Apache-2.0 - https://github.com/bluss/arrayvec
  as-slice 0.2.1 - MIT OR Apache-2.0 - https://github.com/japaric/as-slice
  av-scenechange 0.14.1 - MIT - https://github.com/rust-av/av-scenechange
  av1-grain 0.2.5 - BSD-2-Clause - https://github.com/rust-av/av1-grain
  avif-serialize 0.8.9 - BSD-3-Clause - https://github.com/kornelski/avif-serialize
  base64 0.13.1 - MIT/Apache-2.0 - https://github.com/marshallpierce/rust-base64
  base64 0.22.1 - MIT OR Apache-2.0 - https://github.com/marshallpierce/rust-base64
  bit-set 0.8.0 - Apache-2.0 OR MIT - https://github.com/contain-rs/bit-set
  bit-vec 0.8.0 - Apache-2.0 OR MIT - https://github.com/contain-rs/bit-vec
  bit_field 0.10.3 - Apache-2.0/MIT - https://github.com/phil-opp/rust-bit-field
  bitflags 1.3.2 - MIT/Apache-2.0 - https://github.com/bitflags/bitflags
  bitflags 2.13.2 - MIT OR Apache-2.0 - https://github.com/bitflags/bitflags
  bitstream-io 4.10.0 - MIT/Apache-2.0 - https://github.com/tuffy/bitstream-io
  brotli-decompressor 5.0.3 - BSD-3-Clause/MIT - https://github.com/dropbox/rust-brotli-decompressor
  bytemuck 1.25.2 - Zlib OR Apache-2.0 OR MIT - https://github.com/Lokathor/bytemuck
  byteorder 1.5.0 - Unlicense OR MIT - https://github.com/BurntSushi/byteorder
  byteorder-lite 0.1.0 - Unlicense OR MIT - https://github.com/image-rs/byteorder-lite
  bytes 1.12.1 - MIT - https://github.com/tokio-rs/bytes
  castaway 0.2.4 - MIT - https://github.com/sagebind/castaway
  cfg-if 1.0.5 - MIT OR Apache-2.0 - https://github.com/rust-lang/cfg-if
  chacha20 0.10.2 - MIT OR Apache-2.0 - https://github.com/RustCrypto/stream-ciphers
  chrono 0.4.45 - MIT OR Apache-2.0 - https://github.com/chronotope/chrono
  clipper2-rust 1.2.0 - BSL-1.0 - https://github.com/larsbrubaker/clipper2-rust
  color_quant 1.1.0 - MIT - https://github.com/image-rs/color_quant.git
  compact_str 0.9.1 - MIT - https://github.com/ParkMyCar/compact_str
  console 0.16.6 - MIT - https://github.com/console-rs/console
  core_maths 0.1.1 - MIT - https://github.com/robertbastian/core_maths
  cosmic-text 0.19.0 - MIT OR Apache-2.0 - https://github.com/pop-os/cosmic-text
  cpufeatures 0.3.1 - MIT OR Apache-2.0 - https://github.com/RustCrypto/utils
  crc32fast 1.5.4 - MIT OR Apache-2.0 - https://github.com/srijs/rust-crc32fast
  crc32fast 1.5.5 - MIT OR Apache-2.0 - https://github.com/srijs/rust-crc32fast
  crossbeam-deque 0.8.8 - MIT OR Apache-2.0 - https://github.com/crossbeam-rs/crossbeam
  crossbeam-epoch 0.9.21 - MIT OR Apache-2.0 - https://github.com/crossbeam-rs/crossbeam
  crossbeam-utils 0.8.23 - MIT OR Apache-2.0 - https://github.com/crossbeam-rs/crossbeam
  daachorse 3.0.3 - MIT OR Apache-2.0 - https://github.com/daac-tools/daachorse
  dary_heap 0.3.9 - MIT OR Apache-2.0 - https://github.com/hanmertens/dary_heap
  data-url 0.3.2 - MIT OR Apache-2.0 - https://github.com/servo/rust-url
  derive_builder 0.20.2 - MIT OR Apache-2.0 - https://github.com/colin-kiegel/rust-derive-builder
  either 1.19.0 - MIT OR Apache-2.0 - https://github.com/rayon-rs/either
  encode_unicode 1.0.0 - Apache-2.0 OR MIT - https://github.com/tormol/encode_unicode
  equator 0.4.2 - MIT - https://github.com/sarah-ek/equator/
  equivalent 1.0.3 - Apache-2.0 OR MIT - https://github.com/indexmap-rs/equivalent
  esaxx-rs 0.1.10 - Apache-2.0 - https://github.com/Narsil/esaxx-rs
  exr 1.74.3 - BSD-3-Clause - https://github.com/johannesvollmer/exrs
  fancy-regex 0.17.0 - MIT - https://github.com/fancy-regex/fancy-regex
  fax 0.2.7 - MIT - https://github.com/pdf-rs/fax
  fdeflate 0.3.7 - MIT OR Apache-2.0 - https://github.com/image-rs/fdeflate
  flate2 1.1.10 - MIT OR Apache-2.0 - https://github.com/rust-lang/flate2-rs
  flate2 1.1.11 - MIT OR Apache-2.0 - https://github.com/rust-lang/flate2-rs
  float-cmp 0.9.0 - MIT - https://github.com/mikedilger/float-cmp
  font-types 0.11.3 - MIT OR Apache-2.0 - https://github.com/googlefonts/fontations
  font-types 0.12.7 - MIT OR Apache-2.0 - https://github.com/googlefonts/fontations
  fontdb 0.23.0 - MIT - https://github.com/RazrFalcon/fontdb
  getrandom 0.3.4 - MIT OR Apache-2.0 - https://github.com/rust-random/getrandom
  getrandom 0.4.3 - MIT OR Apache-2.0 - https://github.com/rust-random/getrandom
  gif 0.13.3 - MIT OR Apache-2.0 - https://github.com/image-rs/image-gif
  gif 0.14.2 - MIT OR Apache-2.0 - https://github.com/image-rs/image-gif
  glow 0.18.0 - MIT OR Apache-2.0 OR Zlib - https://github.com/grovesNL/glow
  half 2.7.1 - MIT OR Apache-2.0 - https://github.com/VoidStarKat/half-rs
  harfrust 0.5.2 - MIT - https://github.com/harfbuzz/harfrust
  hashbrown 0.17.1 - MIT OR Apache-2.0 - https://github.com/rust-lang/hashbrown
  hashbrown 0.17.2 - MIT OR Apache-2.0 - https://github.com/rust-lang/hashbrown
  image 0.25.10 - MIT OR Apache-2.0 - https://github.com/image-rs/image
  image-webp 0.2.4 - MIT OR Apache-2.0 - https://github.com/image-rs/image-webp
  imageproc 0.27.0 - MIT - https://github.com/image-rs/imageproc.git
  imagesize 0.13.0 - MIT - https://github.com/Roughsketch/imagesize
  imgref 1.12.3 - CC0-1.0 OR Apache-2.0 - https://github.com/kornelski/imgref
  indexmap 2.14.2 - Apache-2.0 OR MIT - https://github.com/indexmap-rs/indexmap
  indicatif 0.18.6 - MIT - https://github.com/console-rs/indicatif
  itertools 0.14.0 - MIT OR Apache-2.0 - https://github.com/rust-itertools/itertools
  itertools 0.15.0 - MIT OR Apache-2.0 - https://github.com/rust-itertools/itertools
  itoa 1.0.19 - MIT OR Apache-2.0 - https://github.com/dtolnay/itoa
  jxl-bitstream 1.1.0 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  jxl-coding 1.0.1 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  jxl-color 0.11.0 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  jxl-frame 0.13.3 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  jxl-grid 0.6.2 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  jxl-image 0.13.0 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  jxl-jbr 0.2.1 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  jxl-modular 0.11.3 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  jxl-oxide 0.12.6 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  jxl-oxide-common 1.0.0 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  jxl-render 0.12.4 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  jxl-threadpool 1.0.0 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  jxl-vardct 0.11.1 - MIT OR Apache-2.0 - https://github.com/tirr-c/jxl-oxide.git
  kurbo 0.11.3 - Apache-2.0 OR MIT - https://github.com/linebender/kurbo
  lebe 0.5.3 - BSD-3-Clause - https://github.com/johannesvollmer/lebe
  libc 0.2.191 - MIT OR Apache-2.0 - https://github.com/rust-lang/libc
  libloading 0.9.0 - ISC - https://github.com/nagisa/rust_libloading/
  libloading 0.9.1 - ISC - https://github.com/nagisa/rust_libloading/
  libm 0.2.16 - MIT - https://github.com/rust-lang/compiler-builtins
  linebender_resource_handle 0.1.1 - Apache-2.0 OR MIT - https://github.com/linebender/raw_resource_handle
  log 0.4.35 - MIT OR Apache-2.0 - https://github.com/rust-lang/log
  loop9 0.1.5 - MIT - https://gitlab.com/kornelski/loop9.git
  macro_rules_attribute 0.2.3 - Apache-2.0 OR MIT OR Zlib - https://github.com/danielhenrymantilla/macro_rules_attribute-rs
  matrixmultiply 0.3.11 - MIT/Apache-2.0 - https://github.com/bluss/matrixmultiply/
  maybe-owned 0.3.4 - MIT OR Apache-2.0 - https://github.com/rustonaut/maybe-owned
  maybe-rayon 0.1.1 - MIT - https://github.com/shssoichiro/maybe-rayon
  memchr 2.8.3 - Unlicense OR MIT - https://github.com/BurntSushi/memchr
  minimal-lexical 0.2.1 - MIT/Apache-2.0 - https://github.com/Alexhuszagh/minimal-lexical
  miniz_oxide 0.8.9 - MIT OR Zlib OR Apache-2.0 - https://github.com/Frommi/miniz_oxide/tree/master/miniz_oxide
  miniz_oxide 0.9.1 - MIT OR Zlib OR Apache-2.0 - https://github.com/Frommi/miniz_oxide/tree/master/miniz_oxide
  monostate 0.1.18 - MIT OR Apache-2.0 - https://github.com/dtolnay/monostate
  moxcms 0.8.1 - BSD-3-Clause OR Apache-2.0 - https://github.com/awxkee/moxcms.git
  multiversion 0.8.1 - MIT OR Apache-2.0 - https://github.com/calebzulawski/multiversion
  multiversion 0.9.2 - MIT OR Apache-2.0 - https://github.com/calebzulawski/multiversion
  nalgebra 0.35.0 - Apache-2.0 - https://github.com/dimforge/nalgebra
  ndarray 0.17.2 - MIT OR Apache-2.0 - https://github.com/rust-ndarray/ndarray
  new_debug_unreachable 1.0.6 - MIT - https://github.com/mbrubeck/rust-debug-unreachable
  no_std_io2 0.9.4 - Apache-2.0 OR MIT - https://github.com/wcampbell0x2a/no-std-io2
  nom 7.1.3 - MIT - https://github.com/Geal/nom
  nom 8.0.0 - MIT - https://github.com/rust-bakery/nom
  num 0.4.3 - MIT OR Apache-2.0 - https://github.com/rust-num/num
  num-bigint 0.4.8 - MIT OR Apache-2.0 - https://github.com/rust-num/num-bigint
  num-complex 0.4.6 - MIT OR Apache-2.0 - https://github.com/rust-num/num-complex
  num-integer 0.1.47 - MIT OR Apache-2.0 - https://github.com/rust-num/num-integer
  num-iter 0.1.46 - MIT OR Apache-2.0 - https://github.com/rust-num/num-iter
  num-rational 0.4.2 - MIT OR Apache-2.0 - https://github.com/rust-num/num-rational
  num-traits 0.2.19 - MIT OR Apache-2.0 - https://github.com/rust-num/num-traits
  oar-ocr 0.10.2 - Apache-2.0 - https://github.com/greatv/oar-ocr
  oar-ocr-core 0.10.2 - Apache-2.0 - https://github.com/greatv/oar-ocr
  once_cell 1.21.4 - MIT OR Apache-2.0 - https://github.com/matklad/once_cell
  onig 6.5.3 - MIT - https://github.com/iwillspeak/rust-onig
  onig_sys 69.9.3 - MIT - https://github.com/rust-onig/rust-onig
  ort 2.0.0-rc.13 - MIT OR Apache-2.0 - https://github.com/pykeio/ort
  ort-sys 2.0.0-rc.13 - MIT OR Apache-2.0 - https://github.com/pykeio/ort
  owned_ttf_parser 0.25.1 - Apache-2.0 - https://github.com/alexheretic/owned-ttf-parser
  pdfium-render 0.9.5 - MIT OR Apache-2.0 - https://github.com/ajrcarey/pdfium-render
  pico-args 0.5.0 - MIT - https://github.com/RazrFalcon/pico-args
  pin-project-lite 0.2.17 - Apache-2.0 OR MIT - https://github.com/taiki-e/pin-project-lite
  piston-float 1.0.1 - MIT - https://github.com/pistondevelopers/float.git
  png 0.17.16 - MIT OR Apache-2.0 - https://github.com/image-rs/image-png
  png 0.18.1 - MIT OR Apache-2.0 - https://github.com/image-rs/image-png
  portable-atomic 1.15.0 - Apache-2.0 OR MIT - https://github.com/taiki-e/portable-atomic
  ppv-lite86 0.2.21 - MIT OR Apache-2.0 - https://github.com/cryptocorrosion/cryptocorrosion
  primal-check 0.3.4 - MIT OR Apache-2.0 - https://github.com/huonw/primal
  profiling 1.0.18 - MIT OR Apache-2.0 - https://github.com/aclysma/profiling
  pxfm 0.1.30 - BSD-3-Clause OR Apache-2.0 - https://github.com/awxkee/pxfm
  qoi 0.4.1 - MIT/Apache-2.0 - https://github.com/aldanor/qoi-rust
  quick-error 2.0.1 - MIT/Apache-2.0 - http://github.com/tailhook/quick-error
  rand 0.10.3 - MIT OR Apache-2.0 - https://github.com/rust-random/rand
  rand 0.9.5 - MIT OR Apache-2.0 - https://github.com/rust-random/rand
  rand_chacha 0.9.0 - MIT OR Apache-2.0 - https://github.com/rust-random/rand
  rand_core 0.10.1 - MIT OR Apache-2.0 - https://github.com/rust-random/rand_core
  rand_core 0.9.5 - MIT OR Apache-2.0 - https://github.com/rust-random/rand
  rand_distr 0.6.0 - MIT OR Apache-2.0 - https://github.com/rust-random/rand_distr
  rangemap 1.10.0 - MIT/Apache-2.0 - https://github.com/jeffparsons/rangemap
  rav1e 0.8.1 - BSD-2-Clause - https://github.com/xiph/rav1e/
  ravif 0.13.0 - BSD-3-Clause - https://github.com/kornelski/cavif-rs
  rawpointer 0.2.1 - MIT/Apache-2.0 - https://github.com/bluss/rawpointer/
  rayon 1.12.0 - MIT OR Apache-2.0 - https://github.com/rayon-rs/rayon
  rayon-cond 0.4.0 - Apache-2.0/MIT - https://github.com/cuviper/rayon-cond
  rayon-core 1.13.0 - MIT OR Apache-2.0 - https://github.com/rayon-rs/rayon
  read-fonts 0.37.0 - MIT OR Apache-2.0 - https://github.com/googlefonts/fontations
  read-fonts 0.47.0 - MIT OR Apache-2.0 - https://github.com/googlefonts/fontations
  regex 1.13.1 - MIT OR Apache-2.0 - https://github.com/rust-lang/regex
  regex 1.13.2 - MIT OR Apache-2.0 - https://github.com/rust-lang/regex
  regex-automata 0.4.18 - MIT OR Apache-2.0 - https://github.com/rust-lang/regex
  regex-automata 0.4.19 - MIT OR Apache-2.0 - https://github.com/rust-lang/regex
  regex-syntax 0.8.11 - MIT OR Apache-2.0 - https://github.com/rust-lang/regex
  regex-syntax 0.8.12 - MIT OR Apache-2.0 - https://github.com/rust-lang/regex
  resvg 0.45.1 - Apache-2.0 OR MIT - https://github.com/linebender/resvg
  rgb 0.8.53 - MIT - https://github.com/kornelski/rust-rgb
  roxmltree 0.20.0 - MIT OR Apache-2.0 - https://github.com/RazrFalcon/roxmltree
  rustc-hash 2.1.5 - Apache-2.0 OR MIT - https://github.com/rust-lang/rustc-hash
  rustdct 0.7.1 - MIT OR Apache-2.0 - https://github.com/ejmahler/rust_dct
  rustfft 6.4.1 - MIT OR Apache-2.0 - https://github.com/ejmahler/RustFFT
  rustybuzz 0.20.1 - MIT - https://github.com/harfbuzz/rustybuzz
  ryu 1.0.23 - Apache-2.0 OR BSL-1.0 - https://github.com/dtolnay/ryu
  safe_arch 1.2.0 - Zlib OR Apache-2.0 OR MIT - https://github.com/Lokathor/safe_arch
  self_cell 1.3.0 - Apache-2.0 OR GPL-2.0-only - https://github.com/Voultapher/self_cell
  serde 1.0.229 - MIT OR Apache-2.0 - https://github.com/serde-rs/serde
  serde_core 1.0.229 - MIT OR Apache-2.0 - https://github.com/serde-rs/serde
  serde_json 1.0.154 - MIT OR Apache-2.0 - https://github.com/serde-rs/json
  simba 0.10.2 - Apache-2.0 - https://github.com/dimforge/simba
  simd-adler32 0.3.10 - MIT - https://github.com/mcountryman/simd-adler32
  simplecss 0.2.2 - Apache-2.0 OR MIT - https://github.com/linebender/simplecss
  siphasher 1.0.4 - MIT OR Apache-2.0 - https://github.com/jedisct1/rust-siphash
  skrifa 0.40.0 - MIT OR Apache-2.0 - https://github.com/googlefonts/fontations
  skrifa 0.50.0 - MIT OR Apache-2.0 - https://github.com/googlefonts/fontations
  slotmap 1.1.1 - Zlib - https://github.com/orlp/slotmap
  smallvec 1.16.4 - MIT OR Apache-2.0 - https://github.com/servo/rust-smallvec
  smallvec 1.16.5 - MIT OR Apache-2.0 - https://github.com/servo/rust-smallvec
  smallvec 1.16.6 - MIT OR Apache-2.0 - https://github.com/smallvec/smallvec
  smallvec 1.16.7 - MIT OR Apache-2.0 - https://github.com/smallvec/smallvec
  smol_str 0.3.7 - MIT OR Apache-2.0 - https://github.com/rust-lang/rust-analyzer/tree/master/lib/smol_str
  spm_precompiled 0.1.4 - Apache-2.0 - https://github.com/huggingface/spm_precompiled
  stable_deref_trait 1.2.1 - MIT OR Apache-2.0 - https://github.com/storyyeller/stable_deref_trait
  static_assertions 1.1.0 - MIT OR Apache-2.0 - https://github.com/nvzqz/static-assertions-rs
  strength_reduce 0.2.4 - MIT OR Apache-2.0 - http://github.com/ejmahler/strength_reduce
  strict-num 0.1.1 - MIT - https://github.com/RazrFalcon/strict-num
  svgtypes 0.15.3 - Apache-2.0 OR MIT - https://github.com/linebender/svgtypes
  swash 0.2.11 - Apache-2.0 OR MIT - https://github.com/dfrg/swash
  target-features 0.1.6 - MIT OR Apache-2.0 - https://github.com/calebzulawski/target-features
  thiserror 2.0.21 - MIT OR Apache-2.0 - https://github.com/dtolnay/thiserror
  tiff 0.11.3 - MIT - https://github.com/image-rs/image-tiff
  tiny-skia 0.11.4 - BSD-3-Clause - https://github.com/RazrFalcon/tiny-skia
  tiny-skia-path 0.11.4 - BSD-3-Clause - https://github.com/RazrFalcon/tiny-skia/tree/master/path
  tinyvec 1.13.3 - Zlib OR Apache-2.0 OR MIT - https://github.com/Lokathor/tinyvec
  tokenizers 0.23.2 - Apache-2.0 - https://github.com/huggingface/tokenizers
  tracing 0.1.44 - MIT - https://github.com/tokio-rs/tracing
  tracing-core 0.1.36 - MIT - https://github.com/tokio-rs/tracing
  transpose 0.2.3 - MIT OR Apache-2.0 - https://github.com/ejmahler/transpose
  ttf-parser 0.25.1 - MIT OR Apache-2.0 - https://github.com/harfbuzz/ttf-parser
  typed-path 0.12.4 - MIT OR Apache-2.0 - https://github.com/chipsenkbeil/typed-path
  typenum 1.20.1 - MIT OR Apache-2.0 - https://github.com/paholg/typenum
  unicode-bidi 0.3.18 - MIT OR Apache-2.0 - https://github.com/servo/unicode-bidi
  unicode-bidi-mirroring 0.4.0 - MIT/Apache-2.0 - https://github.com/RazrFalcon/unicode-bidi-mirroring
  unicode-ccc 0.4.0 - MIT/Apache-2.0 - https://github.com/RazrFalcon/unicode-ccc
  unicode-linebreak 0.1.5 - Apache-2.0 - https://github.com/axelf4/unicode-linebreak
  unicode-normalization 0.1.26 - (MIT OR Apache-2.0) AND Unicode-3.0 - https://github.com/unicode-rs/unicode-normalization
  unicode-normalization-alignments 0.1.12 - MIT/Apache-2.0 - https://github.com/n1t0/unicode-normalization
  unicode-properties 0.1.5 - (MIT OR Apache-2.0) AND Unicode-3.0 - https://github.com/unicode-rs/unicode-properties
  unicode-script 0.5.9 - MIT OR Apache-2.0 - https://github.com/unicode-rs/unicode-script
  unicode-segmentation 1.13.3 - MIT OR Apache-2.0 - https://github.com/unicode-rs/unicode-segmentation
  unicode-segmentation 1.14.0 - MIT OR Apache-2.0 - https://github.com/unicode-rs/unicode-segmentation
  unicode-vo 0.1.0 - MIT/Apache-2.0 - https://github.com/RazrFalcon/unicode-vo
  unicode-width 0.2.3 - MIT OR Apache-2.0 - https://github.com/unicode-rs/unicode-width
  unicode_categories 0.1.1 - MIT OR Apache-2.0 - https://github.com/swgillespie/unicode-categories
  unit-prefix 0.5.2 - MIT - https://codeberg.org/commons-rs/unit-prefix
  usvg 0.45.1 - Apache-2.0 OR MIT - https://github.com/linebender/resvg
  utf16string 0.2.0 - MIT OR Apache-2.0 - https://github.com/getsentry/utf16string
  v_frame 0.3.9 - BSD-2-Clause - https://github.com/rust-av/v_frame
  vecmath 1.0.0 - MIT - https://github.com/pistondevelopers/vecmath.git
  weezl 0.1.12 - MIT OR Apache-2.0 - https://github.com/image-rs/weezl
  wide 1.7.1 - Zlib OR Apache-2.0 OR MIT - https://github.com/Lokathor/wide
  windows-link 0.2.1 - MIT OR Apache-2.0 - https://github.com/microsoft/windows-rs
  windows-sys 0.59.0 - MIT OR Apache-2.0 - https://github.com/microsoft/windows-rs
  windows-sys 0.61.2 - MIT OR Apache-2.0 - https://github.com/microsoft/windows-rs
  windows-targets 0.52.6 - MIT OR Apache-2.0 - https://github.com/microsoft/windows-rs
  windows_i686_msvc 0.52.6 - MIT OR Apache-2.0 - https://github.com/microsoft/windows-rs
  windows_x86_64_msvc 0.52.6 - MIT OR Apache-2.0 - https://github.com/microsoft/windows-rs
  xmlwriter 0.1.0 - MIT - https://github.com/RazrFalcon/xmlwriter
  y4m 0.8.0 - MIT - https://github.com/image-rs/y4m.git
  yazi 0.2.2 - Apache-2.0 OR MIT - https://github.com/dfrg/yazi
  yoke 0.8.4 - Unicode-3.0 - https://github.com/unicode-org/icu4x
  zeno 0.3.3 - Apache-2.0 OR MIT - https://github.com/dfrg/zeno
  zerocopy 0.8.63 - BSD-2-Clause OR Apache-2.0 OR MIT - https://github.com/google/zerocopy
  zerocopy 0.8.66 - BSD-2-Clause OR Apache-2.0 OR MIT - https://github.com/google/zerocopy
  zerofrom 0.1.8 - Unicode-3.0 - https://github.com/unicode-org/icu4x
  zip 8.6.0 - MIT - https://github.com/zip-rs/zip2
  zmij 1.0.23 - MIT - https://github.com/dtolnay/zmij
  zune-core 0.4.12 - MIT OR Apache-2.0 OR Zlib - https://github.com/etemesi254/zune-image/tree/dev/zune-core
  zune-core 0.5.3 - MIT OR Apache-2.0 OR Zlib - https://github.com/etemesi254/zune-image
  zune-inflate 0.2.54 - MIT OR Apache-2.0 OR Zlib - https://github.com/etemesi254/zune-image/tree/main/zune-inflate
  zune-jpeg 0.4.21 - MIT OR Apache-2.0 OR Zlib - https://github.com/etemesi254/zune-image/tree/dev/crates/zune-jpeg
  zune-jpeg 0.5.15 - MIT OR Apache-2.0 OR Zlib - https://github.com/etemesi254/zune-image/tree/dev/crates/zune-jpeg

End of the Rust libraries.
```

## Licence texts

- [aom-LICENSE.txt](licences/aom-LICENSE.txt)
- [aom-PATENTS.txt](licences/aom-PATENTS.txt)
- [Apache-2.0.txt](licences/Apache-2.0.txt)
- [brotli-LICENSE.txt](licences/brotli-LICENSE.txt)
- [bzip2-LICENSE.txt](licences/bzip2-LICENSE.txt)
- [dav1d-COPYING.txt](licences/dav1d-COPYING.txt)
- [dav1d-PATENTS.txt](licences/dav1d-PATENTS.txt)
- [expat-COPYING.txt](licences/expat-COPYING.txt)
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
- [OFL-1.1-NotoSans.txt](licences/OFL-1.1-NotoSans.txt)
- [ONNXRUNTIME-LICENSE.txt](licences/ONNXRUNTIME-LICENSE.txt)
- [ONNXRUNTIME-ThirdPartyNotices.txt](licences/ONNXRUNTIME-ThirdPartyNotices.txt)
- [openjpeg-LICENSE.txt](licences/openjpeg-LICENSE.txt)
- [pcre2-LICENCE.md](licences/pcre2-LICENCE.md)
- [PDFIUM-LICENCE.txt](licences/PDFIUM-LICENCE.txt)
- [RUST-CRATES-LICENCE.txt](licences/RUST-CRATES-LICENCE.txt)
- [winpthreads-COPYING.txt](licences/winpthreads-COPYING.txt)
- [zlib-LICENSE.txt](licences/zlib-LICENSE.txt)
