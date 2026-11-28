#!/usr/bin/env bash
set -euo pipefail

read -r -p "Enter your name: " name
printf 'Hello, %s! Welcome to Linux Fundamentals.\n' "$name"
