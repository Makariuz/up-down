#!/bin/bash

set -e

Green='\033[0;32m'
Yellow='\033[0;33m'
Color_Off='\033[0m'

target_files() {
  grep -rl '<user>' . \
    --include='*.tf' \
    --include='*.sh' \
    --exclude='setup.sh' || true
}

echo -e "${Green}Running setup script from${Color_Off} ${Yellow}$USER${Color_Off}"

if [ "$1" = "dry-run" ]; then
  echo -e "${Green}Files that will be modified:${Color_Off}"
  target_files
  exit 0
fi

target_files | while read -r file; do
  sed -i '' "s|<user>|$USER|g" "$file"
done
