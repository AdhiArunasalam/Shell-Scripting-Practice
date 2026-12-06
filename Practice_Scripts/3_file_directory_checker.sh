#!/usr/bin/env bash



if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <path>" >&2
    exit 1
fi

TARGET="$1"

if [ -d "$TARGET" ]; then
    echo "'$TARGET' is a directory."
elif [ -f "$TARGET" ]; then
    echo "'$TARGET' is a regular file."
elif [ -e "$TARGET" ]; then
    echo "'$TARGET' exists, but is not a regular file or directory."
else
    echo "'$TARGET' does not exist." >&2
    exit 2
fi
