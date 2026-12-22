#!/usr/bin/env bash
set -euo pipefail

# Folder lokal sumber & sparse-checkout repo tujuan
LOCAL_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_DIR="${LOCAL_DIR}/../.school-assignments-archive"
REMOTE_SUBDIR="${REPO_DIR}/dashboard_soficloud"
MSG="${1:-chore(dashboard_soficloud): sync updates $(date +%Y-%m-%d)}"

if [[ ! -d "${REPO_DIR}/.git" ]]; then
  echo "Clone repo tidak ditemukan di ${REPO_DIR}. Melakukan sparse clone..."
  git clone --filter=blob:none --no-checkout --depth=20 \
    https://github.com/aliefibnu/school-assignments-archive.git "${REPO_DIR}"
  git -C "${REPO_DIR}" sparse-checkout init --cone
  git -C "${REPO_DIR}" sparse-checkout set dashboard_soficloud
  git -C "${REPO_DIR}" checkout main
  git -C "${REPO_DIR}" config user.name "ALIEF IBNU HAMDANI"
  git -C "${REPO_DIR}" config user.email "68096734+aliefibnu@users.noreply.github.com"
fi

# Pastikan cabang lokal selalu terbaru sebelum sinkron
git -C "${REPO_DIR}" pull --rebase origin main

# Mirror 100% isi LOCAL_DIR -> REMOTE_SUBDIR (hapus file di cloud yang tidak ada di lokal)
mkdir -p "${REMOTE_SUBDIR}"
rsync -av --delete \
  --exclude='project/KONSEP REDESIGN SOFICLOUD.fig' \
  --exclude='KONSEP REDESIGN SOFICLOUD.fig' \
  --exclude='.DS_Store' \
  --exclude='Thumbs.db' \
  --exclude='*.tmp' \
  --exclude='*.bak' \
  "${LOCAL_DIR}/" "${REMOTE_SUBDIR}/"

git -C "${REPO_DIR}" add -A dashboard_soficloud

if git -C "${REPO_DIR}" diff --cached --quiet; then
  echo "Sudah 100% sinkron. Tidak ada perubahan untuk di-commit."
  exit 0
fi

git -C "${REPO_DIR}" commit -m "${MSG}"
git -C "${REPO_DIR}" push origin main
echo "Selesai! Folder dashboard_soficloud sudah tersinkron dan ter-push."
