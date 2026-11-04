#!/bin/bash
umask 077

host=${1:-1.1.1.1}
read -r target_key _ <<< "$(printf '%s' "$host" | cksum)"
cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}/tmux-net-ping/$target_key"
mkdir -p "$cache_dir" || exit 1

# Sample three packets within three seconds. macOS -W uses milliseconds.
read -r sent lost latency < <(
ping -n -c 3 -i 0.2 -W 1000 -t 3 "$host" 2>/dev/null | awk '
  BEGIN { sent = 3 }
  match($0, /time[=<][0-9.]+/) {
    latency = substr($0, RSTART + 4, RLENGTH - 4)
    sub(/^[=<]/, "", latency)
    total += latency
    replies++
  }
  /packets transmitted/ {
    sent = $1 + 0
  }
  END {
    lost = sent - replies
    if (lost < 0) lost = 0
    printf "%d %d %s\n", sent, lost, (replies > 0 ? total / replies : "N/A")
  }
'
)

now=$(date +%s)
cutoff=$((now - 10))
# Publish each sample atomically so overlapping status jobs cannot clobber it.
pending=$(mktemp "$cache_dir/pending.XXXXXX") || exit 1
trap 'rm -f -- "$pending"' EXIT
printf '%s %s %s\n' "$now" "$sent" "$lost" > "$pending"
mv -- "$pending" "$cache_dir/$now.${pending##*/}.sample" || exit 1

shopt -s nullglob
expired=()
for sample in "$cache_dir/"*.sample; do
  sample_name=${sample##*/}
  if (( ${sample_name%%.*} <= cutoff )); then
    expired+=("$sample")
  fi
done
if (( ${#expired[@]} )); then
  rm -f -- "${expired[@]}"
fi

# Weight loss by packet count over the last 10 seconds. Keep NET current.
cat "$cache_dir/"*.sample 2>/dev/null | awk -v cutoff="$cutoff" -v latency="$latency" '
  $1 > cutoff { sent += $2; lost += $3 }
  END {
    if (sent > 0 && 100 * lost / sent >= 5) {
      loss = int(100 * lost / sent + 0.5)
      printf "#[fg=white,bg=red]LOSS %d%%", loss
    }
    printf "#[fg=white,bg=color237]NET "
    if (latency != "N/A") {
      printf "%3.0f", latency
    } else {
      printf "%3s", "N/A"
    }
  }
'
