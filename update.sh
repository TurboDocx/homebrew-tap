#!/usr/bin/env bash
# Gives a formula the version and checksums of the newest release: ./update.sh html-to-docx TurboDocx/html-to-docx-blood
set -euo pipefail
formula="Formula/$1.rb"
version="$(curl -fsSLo /dev/null -w '%{url_effective}' "https://github.com/$2/releases/latest")"
version="${version##*/v}"
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
old="$(sed -n 's/^  version "\(.*\)"$/\1/p' "$formula")"
[ "$version" = "$old" ] && exit 0
sums="$(curl -fsSL "https://github.com/$2/releases/download/v$version/SHA256SUMS.txt")"
sed -i "s/^  version \".*\"$/  version \"$version\"/; s#/download/v$old/#/download/v$version/#" "$formula"
for file in $(sed -n 's#^ *url ".*/\(.*\)"$#\1#p' "$formula"); do
  sum="$(awk -v f="$file" '$2 == f { print $1 }' <<< "$sums")"
  [[ "$sum" =~ ^[0-9a-f]{64}$ ]]
  sed -i "\\#/$file\"\$#{n;s/sha256 \".*\"/sha256 \"$sum\"/}" "$formula"
done
