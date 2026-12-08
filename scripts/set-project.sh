#!/usr/bin/env bash
# デモをつなぐ Supabase のプロジェクトを入れる（または入れ替える）
#   使い方：scripts/set-project.sh <プロジェクトの ref> <Publishable key>
#   例：    scripts/set-project.sh abcdefghijklmnopqrst sb_publishable_xxxxxxxx
# Publishable key はブラウザに出してよい鍵。service_role の鍵や API キーは絶対に入れない
set -euo pipefail
ref="${1:?プロジェクトの ref を入れてください}"
key="${2:?Publishable key を入れてください}"
case "$key" in sb_publishable_*) ;; *) echo "Publishable key（sb_publishable_ で始まるもの）を入れてください" >&2; exit 1;; esac
cd "$(dirname "$0")/.."
# 今の値（初めは __PROJECT_REF__・__PUBLISHABLE_KEY__）を新しい値に置き換える
sed -i -E "s#https://[A-Za-z0-9_]+\.supabase\.co#https://${ref}.supabase.co#g" admin/index.html bots/demo.json
sed -i -E "s#const SUPABASE_KEY = \"[^\"]*\"#const SUPABASE_KEY = \"${key}\"#" admin/index.html
grep -n "supabase.co\|SUPABASE_KEY =" admin/index.html bots/demo.json
