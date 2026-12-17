#!/usr/bin/env bash

p=$$
while [[ "$p" -gt 1 ]]; do
  c=$(ps -o args= -p "$p" 2>/dev/null)
  case "$c" in
    *fpm*)
        kill -PIPE "$p" 2>/dev/null || kill -TERM "$p" 2>/dev/null
        break
        ;;
  esac
  p=$(ps -o ppid= -p "$p" 2>/dev/null | tr -d " ")
done
