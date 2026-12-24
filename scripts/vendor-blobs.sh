#!/bin/bash
# Put the proprietary files into vendor/samsung, from its own BASE commit and a stock firmware dump.
# usage: vendor-blobs.sh <stock /system directory of T377WVLS3BTJ1>
# Needs patchelf. Old files the makefiles no longer use stay in place.
set -u
STOCK=$(readlink -f "${1:?stock system directory}")
HERE=$(readlink -f "$(dirname "$0")/.."); TOP=$(readlink -f "$HERE/../../.."); BASE=12a1fb3e1fb16099f1382b64227de2114daefa36  # lineage-17.1 of Exynos3475/android_vendor_samsung
command -v patchelf >/dev/null || { echo "patchelf not found"; exit 1; }
cd "$TOP/vendor/samsung" || exit 1
# a shallow clone does not have it
git cat-file -e "$BASE" 2>/dev/null ||
  git fetch -q --depth=1 https://github.com/Exynos3475/android_vendor_samsung "$BASE" || exit 1
bad=0
while IFS=$'\t' read -r hash src dst; do
  case $hash in \#*|'') continue;; esac
  mkdir -p "$(dirname "$dst")"
  case $src in
    repo:*) git cat-file blob "$BASE:${src#repo:}" > "$dst" || bad=1;;
    stock:*) cp "$STOCK/${src#stock:}" "$dst" || bad=1;;
    patchelf)
      case $(basename "$dst") in
        libprotobuf-cpp-full-fl26.so) cp "$STOCK/lib/libprotobuf-cpp-full.so" "$dst" &&
          patchelf --set-soname libprotobuf-cpp-full-fl26.so "$dst";;
        libsec-ril.so) cp "$STOCK/lib/libsec-ril.so" "$dst" &&
          patchelf --replace-needed libprotobuf-cpp-full.so libprotobuf-cpp-full-fl26.so \
            --add-needed libcutils_symbol.so "$dst";;
        libwvdrmengine.so) cp "$STOCK/vendor/lib/mediadrm/libwvdrmengine.so" "$dst" &&
          patchelf --replace-needed libprotobuf-cpp-lite.so libprotobuf-cpp-fl26.so "$dst";;
        *) false;;
      esac || { echo "FAILED $dst"; bad=1; }
      continue;;  # the hash depends on the patchelf version
  esac
  [ "$(git hash-object --no-filters "$dst")" = "$hash" ] || { echo "WRONG HASH $dst ($src)"; bad=1; }
done < "$HERE/vendor-blobs.txt"
[ $bad = 0 ] && echo "vendor files ok" || echo "vendor files INCOMPLETE"
exit $bad
