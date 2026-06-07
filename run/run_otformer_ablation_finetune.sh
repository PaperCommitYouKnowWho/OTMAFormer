#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

SEEDS="${*:-0}"

echo "Project root: $ROOT_DIR"
echo "Seeds: $SEEDS"
echo

CONFIGS=(
    "configs/OTFormer/ablation_finetune/ogbg-molbbbp-OTFormer-no-ot.yaml"
    "configs/OTFormer/ablation_finetune/ogbg-molbbbp-OTFormer-no-recycling.yaml"
    "configs/OTFormer/ablation_finetune/ogbg-molbbbp-OTFormer-no-rum-ot.yaml"
    "configs/OTFormer/ablation_finetune/ogbg-molclintox-OTFormer-no-ot.yaml"
    "configs/OTFormer/ablation_finetune/ogbg-molclintox-OTFormer-no-recycling.yaml"
    "configs/OTFormer/ablation_finetune/ogbg-molclintox-OTFormer-no-rum-ot.yaml"
)

for seed in $SEEDS; do
    for cfg_file in "${CONFIGS[@]}"; do
        echo "============================================================"
        echo "Config: $cfg_file | Seed: $seed"
        echo "Start: $(date '+%F %T')"
        echo "============================================================"
        pixi run python main.py --cfg "$cfg_file" seed "$seed"
        echo "Finished: $cfg_file (seed=$seed) at $(date '+%F %T')"
        echo
    done
done

echo "All OTFormer ablation finetuning runs completed."
