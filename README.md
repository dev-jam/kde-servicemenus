# kde-servicemenus

Service menus (right-click actions) for Dolphin and Krusader, KDE's file
managers: convert audio and video, compare files and folders, check FLAC
files, show media information, pack archives, PDFs and DVD ISO images,
monitor a folder for activity, open a folder as root or in Konsole, copy
paths and build Debian packages.

## Menus and what they need

Most menus call other programs; a menu whose program is missing fails
when it is used. Several call commands of
[devjam-tools](https://github.com/dev-jam/devjam-tools).

| File | Menu | Program |
| --- | --- | --- |
| `convert-audio.desktop` | Convert to FLAC, WAV or MP3 | `aud-convert-codec`, `aud-convert-channels` (devjam-tools) |
| `convert-video.desktop` | Convert video to MP4 or MKV, recompress to MP4 | `vid-convert-container`, `vid-convert-codec` (devjam-tools) |
| `pacpl.desktop` | Perl Audio Converter | pacpl |
| `check-flac.desktop` | Check integrity of FLAC files | `check-flac` (devjam-tools) |
| `change-fourcc.desktop` | Change FourCC to XVID | `change-fourcc` (devjam-tools) |
| `convert-folder-to-video-iso.desktop` | VIDEO_TS folder to ISO | `convert-folder-to-video-iso` (devjam-tools) |
| `mediainfo.desktop`, `mediainfo-simple.desktop` | Media information | mediainfo, kdialog; `mediainfo-gui-multi` (devjam-tools) |
| `identify-image.desktop` | Identify Image | ImageMagick (identify), kdialog |
| `concatenate2pdf.desktop` | Concatenate images to one PDF | ImageMagick |
| `concatenating.desktop` | Concatenate files | |
| `tar-separately.desktop` | Compress each file or folder to tar (zstd, lz4, gzip) | `tar-all-files` (devjam-tools) |
| `compare-folders-fclones.desktop` | Duplicate and unique files | `check-*-fclones` (devjam-tools), fclones |
| `meld-menu.desktop`, `meld-simple.desktop` | Compare in Meld | meld |
| `kompare-simple.desktop` | Compare in Kompare | kompare |
| `diffoscope-compare.desktop` | Compare in diffoscope | `compare-diffoscope` (devjam-tools), diffoscope, konsole |
| `csv2tsv.desktop`, `evtx2xml.desktop` | Convert CSV to TSV, EVTX to XML | `csv2tsv`, `evtx2xml` (devjam-tools) |
| `edf2asc.desktop` | EyeLink EDF to ASC | edf2asc (SR Research) |
| `disk-usage.desktop` | Disk usage | k4dirstat |
| `find-files-kfind.desktop` | Find files and folders | kfind |
| `monitor-folder-for-activity.desktop` | Monitor a folder for activity | inotify-tools, konsole |
| `open-as-root.desktop` | Open as root | dolphin, kio-admin |
| `open-with-konsole.desktop` | Open Konsole here | konsole |
| `pathname-clipboard.desktop` | Copy paths to the clipboard | `copy-quoted-paths` (devjam-tools) |
| `send-to-desktop.desktop` | Send to Desktop (create link) | |
| `build-deb.desktop` | Build .deb packages in dist/ (+ lintian) | `build-deb-package` ([devjam-debian-tools](https://github.com/dev-jam/debian-packages/tree/main/devjam-debian-tools)), konsole |

## Install

```sh
make install                                  # /usr/local/share/kio/servicemenus
make install PREFIX=/usr DESTDIR=/tmp/stage   # staged, for packaging
```

Dolphin reads service menus from the `kio/servicemenus` directory of
every XDG data directory (`/usr/share`, `/usr/local/share`,
`~/.local/share`). `make check` checks that every file is a service
menu.

## Packages

* Debian: `devjam-kde-servicemenus` in the apt repository
  <https://dev-jam.github.io/debian/>. Its packaging lives in
  <https://github.com/dev-jam/debian-packages/tree/main/devjam-kde-servicemenus>.

## License

GPL-3.0-or-later, see [LICENSE](LICENSE), except:

* `send-to-desktop.desktop`: from the Dolphin Services Easy Quick Install
  Suite by intika (2019, https://github.com/Intika-Linux-Plasmoid),
  GPL-3.0 according to its header.
* `identify-image.desktop`: by piotr4@gmail.com (header "IdentifyImage
  version 1.0"); the header states no licence.
