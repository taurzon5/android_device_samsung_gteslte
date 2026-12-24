# Changed Android files

Complete files that replace those of the LineageOS projects. `scripts/setup.sh` installs them after each sync.
`files.txt` has the version that each one was made from.

| Project | Change |
|---|---|
| frameworks/base | SystemUI: Quick Settings tiles and notifications are drawn as plain round shapes, which the GPU does directly |
| hardware/broadcom/wlan | The Wi-Fi HAL works without vendor events, which this kernel driver does not have |
| hardware/interfaces (gnss) | The GPS service no longer crashes when callbacks change while they run |
| hardware/interfaces (graphics) | Only real changes are reported to the display HAL, so that it can keep reusing finished layers |
| packages/apps/Settings | Battery level and battery health on the About screen |
| packages/modules/NetworkStack | Broken connections are detected by DNS only: the TCP check cannot read the answers of this old kernel |
| packages/providers/MediaProvider | Faster listings of large folders |
| system/apex | The image tool uses Android's own file system settings, not those of the build computer |
| system/core | Swap is turned off before /data is unmounted at shutdown |

If `setup.sh` says that a file is not the version we changed, LineageOS has updated it: make our change in the new file, copy
it here and put its old hash (`git rev-parse HEAD:<file>` in its project) into `files.txt`.

The files keep their own licenses.
