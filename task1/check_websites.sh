#!/usr/bin/env bash

set -u

websites=(
  "https://google.com"
  "https://facebook.com"
  "https://twitter.com"
)

log_file="website_status.log"

: > "$log_file"

for website in "${websites[@]}"; do
  http_code=$(curl -L --silent --output /dev/null --write-out "%{http_code}" \
    --connect-timeout 10 --max-time 20 "$website")

  if [[ "$http_code" == "200" ]]; then
    status="UP"
  else
    status="DOWN"
  fi

  echo "$website is $status" | tee -a "$log_file"
done

echo "Results have been written to $log_file"
