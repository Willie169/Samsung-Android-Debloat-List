#!/usr/bin/env bash

raw="$(cat raw.txt)"
echo "$raw" | sort -u >raw.txt

cat >disable.sh <<'EOFEOF'
while IFS= read -r line; do
EOFEOF
cat >uninstall.sh <<'EOFEOF'
while IFS= read -r line; do
EOFEOF

# shellcheck disable=2016
sed 's/^/pm disable --user "$line" /g' raw.txt >>disable.sh
# shellcheck disable=2016
sed 's/^/pm uninstall --user "$line" /g' raw.txt >>uninstall.sh

cat >>uninstall.sh <<'EOFEOF'
done <<EOF
$(pm list users | tail -n+2 | sed 's/^.*UserInfo{//; s/:.*}.*$//')
EOF
EOFEOF
cat >>disable.sh <<'EOFEOF'
done <<EOF
$(pm list users | tail -n+2 | sed 's/^.*UserInfo{//; s/:.*}.*$//')
EOF
EOFEOF

{
  printf '["'
  perl -0pe 's/\n/","/g; s/,"$/]/;' raw.txt
} >hail.txt

{
  epoch="$(git log -1 --format=%ct -- raw.txt 2>/dev/null)"
  printf '{\n  "name": "Samsung Android Debloat List",\n  "description": "https:\\/\\/github.com\\/Willie169\\/Samsung-Android-Debloat-List",\n  "createdDate": %s,\n  "version": "%s",\n  "apps": [\n    {\n      "packageName": "' "$epoch" "$epoch"
  perl -0pe 's/\n/"\n    },\n    {\n      "packageName": "/g; s/,\n    {\n      "packageName": "$/\n  ]\n}/;' raw.txt
} >canta.json

wget -O 'Universal Android Debloater Next Generation/uad_lists.json' https://raw.githubusercontent.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/main/resources/assets/uad_lists.json
