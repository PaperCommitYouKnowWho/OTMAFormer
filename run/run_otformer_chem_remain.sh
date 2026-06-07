#!/bin/bash
# Run remaining OTFormer chem finetune datasets sequentially
set -e
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

for ds in muv hiv bace tox21 sider; do
    echo "===== Starting ogbg-mol${ds} ====="
    rm -rf "results/finetune/ogbg-mol${ds}-OTFormer-finetune-chem"
    pixi run python main.py \
        --cfg "configs/OTFormer/finetune/ogbg-mol${ds}-OTFormer-finetune-chem.yaml" \
        wandb.use False
    echo "===== Finished ogbg-mol${ds} ====="
done

echo "===== ALL DONE ====="
