#!/usr/bin/env bash
set -euo pipefail

read -r -p "First integer: " a
read -r -p "Operator (+ - * /): " op
read -r -p "Second integer: " b

[[ "$a" =~ ^-?[0-9]+$ && "$b" =~ ^-?[0-9]+$ ]] || {
  echo "Please enter valid integers." >&2
  exit 1
}

case "$op" in
  +) result=$((a + b)) ;;
  -) result=$((a - b)) ;;
  '*') result=$((a * b)) ;;
  /)
    (( b != 0 )) || { echo "Division by zero is not allowed." >&2; exit 1; }
    result=$((a / b))
    ;;
  *) echo "Unsupported operator." >&2; exit 1 ;;
esac

printf 'Result: %s\n' "$result"
