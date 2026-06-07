#!/bin/bash
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"
exec > >(tee /tmp/otformer_mcl_s42_r3.log) 2>&1

for exp in \
  ogbg-molbbbp-OTFormer-finetune-chem \
  ogbg-molclintox-OTFormer-finetune-chem \
  ogbg-molbace-OTFormer-finetune-chem \
  ogbg-moltox21-OTFormer-finetune-chem \
  ogbg-molsider-OTFormer-finetune-chem \
  ogbg-molhiv-OTFormer-finetune-chem \
  ogbg-molmuv-OTFormer-finetune-chem; do
  cfg="configs/OTFormer/finetune/${exp}.yaml"
  echo "===== START ${exp} ====="
  rm -rf "results/finetune/${exp}/0" "results/finetune/${exp}/1" "results/finetune/${exp}/2"
  pixi run python main.py --cfg "$cfg" --repeat 3 wandb.use False
  echo "===== END ${exp} ====="
done

echo "===== ALL DONE ====="
