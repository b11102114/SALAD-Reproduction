# SALAD Reproduction (IMS Final Project, Fall 2026)

This fork reproduces **DINOv2 SALAD** (Izquierdo & Civera, CVPR 2024) for the
Intelligent Manufacturing Systems course. It is not the official repository;
the original README is kept below.

## Changes from the official setup
- Validation during training uses **Pittsburgh 30k only** (the official config also uses MSLS-val).
- Evaluation batch size reduced to **64** because of system memory limits.
- PyTorch Lightning checkpoints were converted to state dicts before running `eval.py`.
- No changes to the model architecture.

## Environment
- 1 × RTX 3090 (24 GB), PyTorch 2.1.0, CUDA 12.1
- Training: 4 epochs on GSV-Cities, about 36 minutes

## Results (Recall@1 / @5 / @10, %, 322 × 322)

| Dataset | Paper | Official weights | Our reproduction |
|---|---|---|---|
| Pitts250k-test | 95.1 / 98.5 / 99.1 | 95.10 / 98.59 / 99.17 | 94.88 / 98.51 / 99.21 |
| MSLS-val | 92.2 / 96.4 / 97.0 | 92.03 / 96.35 / 96.89 | 91.62 / 96.22 / 96.49 |
| Nordland | 76.0 / 89.2 / 92.0 | 76.49 / 89.35 / 91.99 | 73.70 / 88.22 / 92.14 |
| SPED | 92.1 / 96.2 / 96.5 | 92.09 / 96.05 / 96.54 | 91.27 / 95.55 / 96.87 |

Single training run; differences on Nordland R@1 (−2.30 pp) are not yet explained.

## How to reproduce
```bash
conda env create -f environment.yml
python3 main.py                      # train
python3 eval.py --ckpt_path <ckpt> --image_size 322 322 --batch_size 64 \
    --val_datasets MSLS Nordland SPED pitts250k_test
```

---
*(Original README below)*
