#!/bin/bash

set -u

DIRS=(/var/log /etc /home)

for dir in "${DIRS[@]}"; do
  if [ -d "$dir" ]; then
    du -sh "$dir" 2>/dev/null
  else
    echo "Propusk: $dir ne suchestvuet ili eto ne katalog" >$2
  fi
done

exit 0
