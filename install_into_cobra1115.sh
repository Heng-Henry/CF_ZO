#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 /abs/path/to/cobra_1115" >&2
  exit 1
fi

SRC_ROOT="$(cd "$(dirname "$0")" && pwd)"
DST_ROOT="$1"

if [[ ! -d "$DST_ROOT" ]]; then
  echo "[ERROR] target not found: $DST_ROOT" >&2
  exit 1
fi

STAMP="$(date +%Y%m%d_%H%M%S)"
BACKUP_DIR="$DST_ROOT/.cfzo_backup_${STAMP}"
mkdir -p "$BACKUP_DIR"

FILES=(
  "cobra/models/backbones/llm/mamba.py"
  "cobra/models/mamba/modeling_mamba.py"
  "cobra/models/mamba/mamba_cfzo.py"
  "cobra/models/vlms/cobra.py"
  "cobra/training/optimizer/__init__.py"
  "cobra/training/optimizer/cf_zo.py"
  "scripts/offline_calibration.py"
  "scripts/slurm_cfzo_grid.sh"
)

for rel in "${FILES[@]}"; do
  src="$SRC_ROOT/$rel"
  dst="$DST_ROOT/$rel"
  if [[ ! -f "$src" ]]; then
    echo "[ERROR] missing source file: $src" >&2
    exit 1
  fi

  mkdir -p "$(dirname "$dst")"
  if [[ -f "$dst" ]]; then
    mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
    cp -f "$dst" "$BACKUP_DIR/$rel"
  fi
  cp -f "$src" "$dst"
  echo "[OK] installed $rel"
done

echo "[DONE] CF-ZO files installed into: $DST_ROOT"
echo "[DONE] Backup saved at: $BACKUP_DIR"
