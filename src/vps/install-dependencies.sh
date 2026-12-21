#!/bin/bash

get_elevate_cmd() {
  if [ "$(id -u)" -eq 0 ]; then
    ELEVATE=""
    return 0
  fi

  if command -v sudo >/dev/null 2>&1; then
    ELEVATE="sudo"
    return 0
  fi

  if command -v doas >/dev/null 2>&1; then
    ELEVATE="doas"
    return 0
  fi

  if command -v su >/dev/null 2>&1 && [ -t 0 ]; then
    # Only offer su when an interactive terminal (TTY) is attached
    ELEVATE="su_root"
    return 0
  fi

  return 1
}

run_as_root() {
  if [ -z "$ELEVATE" ]; then
    "$@"
  elif [ "$ELEVATE" = "su_root" ]; then
    # Escape arguments for sh -c inside su
    cmd=""
    for arg in "$@"; do
      escaped=$(printf '%s' "$arg" | sed "s/'/'\\\\''/g")
      cmd="$cmd '$escaped'"
    done
    su - root -c "$cmd"
  else
    "$ELEVATE" "$@"
  fi
}

ensure_deps() {
  missing=""
  for cmd in curl ca-certificates sudo; do
    command -v "$cmd" >/dev/null 2>&1 || missing="$missing $cmd"
  done
  [ -z "$missing" ] && return 0

  if ! get_elevate_cmd; then
    echo "Error: missing$missing and no root/sudo/doas access available. Run as root or install them first." >&2
    return 1
  fi

  if command -v apt-get >/dev/null 2>&1; then
    run_as_root env DEBIAN_FRONTEND=noninteractive apt-get update -qq && \
      run_as_root env DEBIAN_FRONTEND=noninteractive apt-get install -y -qq $missing
  elif command -v apk >/dev/null 2>&1; then
    run_as_root apk add --no-cache $missing
  elif command -v dnf >/dev/null 2>&1; then
    run_as_root dnf install -y -q $missing
  elif command -v yum >/dev/null 2>&1; then
    run_as_root yum install -y -q $missing
  elif command -v pacman >/dev/null 2>&1; then
    run_as_root pacman -Sy --noconfirm --needed $missing
  elif command -v zypper >/dev/null 2>&1; then
    run_as_root zypper --non-interactive install -y $missing
  elif command -v brew >/dev/null 2>&1; then
    brew install $missing
  else
    echo "Error: unsupported package manager. Install manually:$missing" >&2
    return 1
  fi
}

ensure_deps
