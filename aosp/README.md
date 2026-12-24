# Changed Android files

Complete files that replace those of the LineageOS projects. `scripts/setup.sh` installs them after each sync.
`files.txt` has the version that each one was made from.

| Project | Change |
|---|---|
| art, external/perfetto | They accept the memfd support of this old kernel |
| frameworks/av | Support for the old camera interface (HAL1), from LineageOS 18.1. Never compiled |
| frameworks/base (camera2/legacy) | The new camera API on top of the old one, from LineageOS 18.1. Never compiled |
| frameworks/base (SystemUI) | The wallpaper is not larger than the display hardware can show |
| hardware/broadcom/wlan | The Wi-Fi HAL works without vendor events, which this kernel driver does not have |
| hardware/interfaces (gnss) | The GPS service no longer crashes when callbacks change while they run |
| hardware/interfaces (graphics) | Only real changes are reported to the display HAL, so that it can keep reusing finished layers |
| hardware/lineage/interfaces | A missing include in the old camera interface |
| system/core | Swap is turned off before /data is unmounted at shutdown |

If `setup.sh` says that a file is not the version we changed, LineageOS has updated it: make our change in the new file, copy
it here and put its old hash (`git rev-parse HEAD:<file>` in its project) into `files.txt`.

The files keep their own licenses.
