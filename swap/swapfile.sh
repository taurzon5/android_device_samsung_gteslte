#!/vendor/bin/sh
# Create and enable a 1 GB swap file on /data. zswap compresses swapped pages in RAM and writes little to
# this file: the file mostly sets how much zswap may hold. With 1 GB instead of 512 MB every app of a
# 12-app round robin stayed in memory, and switching back was 12-30% faster.
F=/data/vendor/swap/swapfile
MB=1024

fail() { log -t swapfile "$1"; exit 1; }

# already active?
while read -r file _; do
    [ "$file" = "$F" ] && exit 0
done < /proc/swaps

if [ ! -f "$F" ]; then
    # leave 1 GB free on /data
    set -- $(stat -f -c '%a %S' "${F%/*}")
    [ $(($1 / 1024 * $2 / 1024)) -gt $((MB + 1024)) ] || fail "not enough space on /data for $MB MB"
    # under another name until it is complete, or an interrupted boot would leave a broken file
    dd if=/dev/zero of="$F.tmp" bs=1048576 count=$MB 2>/dev/null || fail "cannot write $F.tmp"
    chmod 600 "$F.tmp"
    mkswap "$F.tmp" >/dev/null || fail "mkswap failed"
    sync
    mv "$F.tmp" "$F" || fail "cannot rename $F.tmp"
fi
swapon "$F" || fail "swapon failed"
log -t swapfile "swap on $F"
