#!/bin/bash

if [ $# -ne 1 ]; then
   echo "Ispolzovanie: $0 <put_k_fail>" >&2
   exit 1
fi

file="$1"

if [ -f "$file" ]; then
   echo "Peredanni put: [$file]"
   size=$(stat -c %s "$file")
   permissions=$(stat -c %A "$file")

   echo "File: $file"
   echo "Razmer: $size bait"
   echo "Prava: $permissions"
   exit 0
else
   echo "Oshibka: faile '$file' ne suchestvuet ili ne obichni fail." >&2
   exit 1
fi
