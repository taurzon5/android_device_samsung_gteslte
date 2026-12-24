#!/bin/bash
# Put the changed Android files of aosp/ into the LineageOS tree. vendorsetup.sh runs this from build/envsetup.sh, the
# first step after a sync. A file is only replaced if it is the version that our copy was made from (aosp/files.txt), so
# later changes by LineageOS are never overwritten. Says only what it did and what is missing.
D=$(readlink -f "$(dirname "$(readlink -f "$0")")/.."); TOP=$(readlink -f "$D/../../.."); rc=0; n=0

while IFS=$'\t' read -r orig file; do
  case $orig in \#*|'') continue;; esac
  dest=$TOP/$file; ours=$D/aosp/$file
  cmp -s "$ours" "$dest" && continue
  now=-; [ -e "$dest" ] && now=$(git hash-object --no-filters "$dest")
  if [ "$now" != "$orig" ]; then
    if [ "$now" = - ]; then echo "gteslte: $file is missing, run repo sync"
    else echo "gteslte: not replaced, it is not the version we changed: $file"; fi
    rc=1; continue
  fi
  mkdir -p "$(dirname "$dest")" && cat "$ours" > "$dest" && n=$((n + 1)) || rc=1
done < "$D/aosp/files.txt"
[ $n = 0 ] || echo "gteslte: installed $n changed Android files"

[ -e "$TOP/vendor/samsung/gteslte/proprietary/lib/libsec-ril.so" ] || {
  echo "gteslte: Samsung files missing, run device/samsung/gteslte/scripts/vendor-blobs.sh <stock /system>"; rc=1; }
exit $rc
