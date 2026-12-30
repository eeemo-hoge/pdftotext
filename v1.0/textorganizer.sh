#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "使い方: $0 入力.txt 出力.txt" >&2
  exit 1
fi

input=$1
output=$2

if [[ ! -f "$input" ]]; then
  echo "エラー: ファイルが見つかりません: $input" >&2
  exit 1
fi

tr '\f' '\n' < "$input" |
awk '
  /Bookeyアプリをインストールして、全文と音/ {
    skip = 1
    next
  }

  skip {
    if (/声をアンロックする/) skip = 0
    next
  }

  {
    sub(/\r$/, "")
    sub(/[[:space:]]+$/, "")
    if ($0 == "") {
      if (!blank) print ""
      blank = 1
    } else {
      print
      blank = 0
    }
  }
' |
sed '/^[[:space:]]*$/N;/^\n$/D' > "$output"

echo "整形しました: $output"
