## Building

[`aosp/`](aosp) has the Android files that we changed, and `vendor-blobs.txt` lists the Samsung files that the ROM needs.

1. Set up LineageOS 18.1 and download everything:

   ```bash
   repo init -u https://github.com/LineageOS/android.git -b lineage-18.1 --git-lfs --depth=1
   mkdir -p .repo/local_manifests
   curl -o .repo/local_manifests/gteslte.xml https://raw.githubusercontent.com/taurzon5/android_device_samsung_gteslte/lineage-18.1/local_manifest.xml
   repo sync -c --no-tags
   ```
2. Put GCC `arm-eabi-4.8` in `prebuilts/gcc/linux-x86/arm/arm-eabi-4.8`.
3. Add the Samsung files from the system partition of the stock firmware T377WVLS3BTJ1. This needs `patchelf`:

   ```bash
   device/samsung/gteslte/scripts/vendor-blobs.sh /path/to/stock/system
   ```
4. Build. The first command also installs our changed Android files, and says what is still missing:

   ```bash
   source build/envsetup.sh
   lunch lineage_gteslte-userdebug
   m bootimage systemimage
   ```

If a later `repo sync` stops because of a changed file, LineageOS has updated that file. Run `git checkout .` in the project
it names, and sync again.

## Android 11 port (this branch)

**All of the work on the Android 11 port was done by Claude** (Anthropic's AI model, running in
Claude Code): code, debugging, tests and documentation. taurzon5 directed it and provided and tested
on the tablet. Based on the trees of
[Lost-Entrepreneur439](https://github.com/Lost-Entrepreneur439) and
[Exynos3475](https://github.com/Exynos3475).

An earlier state of this branch runs on the SM-T377W. This cleaned-up version has not been
built into a ROM yet. Use it with the `lineage-18.1` branch of
[android_kernel_samsung_exynos3475](https://github.com/taurzon5/android_kernel_samsung_exynos3475).
Each change is also available on its own as a `fix/*` or `feature/*` branch.

Everything that was changed and why, what was tested and what is left: [CLAUDE_SUMMARY.md](CLAUDE_SUMMARY.md).
