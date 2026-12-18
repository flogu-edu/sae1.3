#!/bin/bash

if [ -z "$1" ]; then
    echo "Erreur : tu dois donner un mot."
    exit 1
fi

find . -type f -name "*$1*" -exec ls -lS {} + 2>/dev/null | head -3


