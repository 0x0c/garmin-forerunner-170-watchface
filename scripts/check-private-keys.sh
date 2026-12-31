#!/bin/sh
# ステージされたファイルに秘密鍵が含まれていたらコミットを止める。
# Connect IQ の developer_key はバイナリ (DER) で、gitleaks では検出できないため、
# ファイル名と中身の両方をここで確認する。鍵の内容は出力しない。
set -u

if ! command -v openssl >/dev/null 2>&1; then
  echo "openssl が見つからないため、秘密鍵を確認できません。" >&2
  exit 1
fi

git -c core.quotePath=false diff --cached --name-only --diff-filter=d --no-renames | {
  status=0
  while IFS= read -r path; do
    case "${path##*/}" in
      developer_key|developer_key.*|*.der|*.p8|*.p12|*.pfx|*.jks|*.keystore)
        echo "秘密鍵の可能性があるファイル名です: $path" >&2
        status=1
        continue
        ;;
    esac
    # DER は 0x30 で始まる。それ以外は openssl を起動せずに飛ばす
    first=$(git cat-file blob ":$path" 2>/dev/null | head -c 1 | od -An -tx1 | tr -d ' \n')
    [ "$first" = "30" ] || continue
    if git cat-file blob ":$path" | openssl pkey -inform DER -passin pass: -noout >/dev/null 2>&1; then
      echo "中身が秘密鍵 (DER) です: $path" >&2
      status=1
    fi
  done
  exit "$status"
}
