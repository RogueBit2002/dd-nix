sudo bash -c '
for pid in /proc/[0-9]*; do
    n=$(grep -h "^inotify wd:" "$pid"/fdinfo/* 2>/dev/null | wc -l)
    if ((n)); then
        printf "%8d  %s  (%s)\n" "$n" "${pid##*/}" "$(cat "$pid/comm" 2>/dev/null)"
    fi
done
' | sort -rn
