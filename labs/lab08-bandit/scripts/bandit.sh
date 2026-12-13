#!/usr/bin/env bash
set -euo pipefail


if [[ $# -ne 1 ]]; then
    printf 'Usage: %s <level>\n' "$0" >&2
    exit 1
fi

level=$1
if [[ ! $level =~ ^[0-9]+$ ]]; then
    printf 'Error: level must be a whole number from 0 to 12.\n' >&2
    exit 1
fi

if [[ ! $level =~ ^0*([0-9]|1[0-2])$ ]]; then
    printf 'Error: level must be between 0 and 12.\n' >&2
    exit 1
fi

user="bandit${BASH_REMATCH[1]}"
exec ssh -p 2220 "$user@bandit.labs.overthewire.org"
