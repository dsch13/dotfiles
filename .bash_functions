#!/usr/bin/env bash

free-port() {
  local port=$1
  if [ -z "$port" ]; then
    echo "Usage: free-port <port>"
    return 1
  fi

  # Get processes listening on the port
  local processes
  processes="$(lsof -nP -iTCP:"$port" -sTCP:LISTEN 2>/dev/null)"
  if [ -z "$processes" ]; then
    echo "Port $port is not in use."
    return 0
  fi

  # Format the process list and select PID to kill
  local choice pid
  local formatted="$(echo "$processes" | tail -n +2 | awk '{printf "%-8s %-20s %s\n",$2,$1,$9}')"

  if [ "$(echo "$formatted" | wc -l)" -eq 1 ]; then
    # Single process - auto-select it
    choice="$formatted"
    echo "Found process on port $port:"
    echo "$choice"
  else
    # Multiple processes - use fzf to select
    choice="$(echo "$formatted" | fzf --prompt="Select process to kill on port $port: ")"
    [ -z "$choice" ] && return 0
  fi

  pid="$(echo "$choice" | awk '{print $1}')"

  # Confirm and kill
  read -r -p "Kill process $pid? [y/N] " response
  if [[ "$response" =~ ^[Yy]$ ]]; then
    echo "Killing PID $pid on port $port"
    kill -9 "$pid"
  else
    echo "Operation cancelled"
  fi
}

kill-tmux() {
  local servers
  # Safely find socket files without alias or color interference
  servers="$(find "/tmp/tmux-$(id -u)/" -maxdepth 1 -type s -printf "%f\n" 2>/dev/null)"

  if [ -z "$servers" ]; then
    echo "No tmux servers found."
    return 0
  fi

  local choice
  if [ "$(echo "$servers" | wc -l)" -eq 1 ]; then
    # Single server - auto-select it
    choice="$servers"
    echo "Found tmux server: $choice"
  else
    # Multiple servers - use fzf to select
    choice="$(echo "$servers" | fzf --prompt="Select tmux server to kill: ")"
    [ -z "$choice" ] && return 0
  fi

  # Confirm and kill
  read -r -p "Kill tmux server '$choice'? [y/N] " response
  if [[ "$response" =~ ^[Yy]$ ]]; then
    echo "Killing tmux server '$choice'"
    # tmux -L specifies the socket name to target
    tmux -L "$choice" kill-server
  else
    echo "Operation cancelled"
  fi
}
