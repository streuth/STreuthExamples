#!/bin/sh
# Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.
set -eu

if [ "$#" -ne 1 ] || [ ! -d "$1/src" ]; then
    echo 'Give the path to your Browser workspace (the folder containing src).' >&2
    exit 2
fi
template=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
src=$(CDPATH= cd -- "$1/src" && pwd)
review=$(mktemp -d "$src/diff-review.XXXXXX")
mkdir "$review/DiskReview" "$review/GitReview"
sed 's/amount/size/g' "$template/Main.st" > "$review/DiskReview/Main.st"
cd "$review/GitReview"
cp "$template/Main.st" "$template/Other.st" "$template/.streuth-workset.st" .
git init -q
git add -- Main.st Other.st .streuth-workset.st
git -c user.name='Tutorial' -c user.email=tutorial@example.invalid -c core.hooksPath=/dev/null \
    commit -q --no-gpg-sign -m 'Start the comparison tutorial'
sed 's/let amount := 10/let amount := 20/' "$template/Main.st" > Main.st
sed 's/let other := 1/let other := 2/' "$template/Other.st" > Other.st
printf '%s\n' "$review"
