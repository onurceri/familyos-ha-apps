#!/bin/sh
# Entry point of the Home Assistant app: options -> environment, /data ownership, then FamilyOS
# as the unprivileged `node` user. Nothing here prints option values (a base address is the
# only thing a log would ever need, and FamilyOS logs that itself).
set -eu

OPTIONS=/data/options.json

# Prints one option's value, or nothing when it is missing or empty.
option() {
  [ -r "$OPTIONS" ] || return 0
  node -e '
    const v = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"))[process.argv[2]];
    if (v !== undefined && v !== null && String(v).trim() !== "") process.stdout.write(String(v).trim());
  ' "$OPTIONS" "$1"
}

# Exports NAME from the option when it is set.
export_option() {
  value=$(option "$2")
  if [ -n "$value" ]; then
    export "$1=$value"
  fi
}

export_option FAMOS_BASE_URL base_url
export_option FAMOS_TRUSTED_ORIGINS trusted_origins
export_option LOG_LEVEL log_level

# Home Assistant mounts /data owned by root. Once it belongs to `node`, a restart skips the walk.
NODE_UID=$(id -u node)
NODE_GID=$(id -g node)
if [ "$(stat -c %u /data)" != "$NODE_UID" ]; then
  chown -R "$NODE_UID:$NODE_GID" /data
fi

export HOME=/home/node
exec setpriv --reuid="$NODE_UID" --regid="$NODE_GID" --init-groups \
  node --enable-source-maps /app/server/famos.mjs serve
