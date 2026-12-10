#!/bin/sh
# Queue a finished Jellyfin Live TV recording in Transcoder Pipeline.
#
# Jellyfin: Dashboard > Live TV > Recording Post Processing
#   Post-processing application: the path of this file (make it executable: chmod +x)
#   Arguments: "{path}"
#
# The app's Settings > Jellyfin tab shows this same script with the URL and token filled in.
# Jellyfin does not show a script's output in its own logs, so this one keeps its own log file.
URL='http://YOUR-HOME-ASSISTANT-IP:5000/api/webhook/recording'
TOKEN='YOUR-WEBHOOK-TOKEN'
LOG="${TMPDIR:-/tmp}/transcoder-recording-hook.log"
[ -n "$1" ] || exit 0
{
  echo "$(date '+%F %T') queue: $1"
  curl -sS -m 15 -H "X-Webhook-Token: $TOKEN" --data-urlencode "path=$1" "$URL"
  echo
} >> "$LOG" 2>&1
exit 0
