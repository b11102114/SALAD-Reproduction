# SALAD Reproduction (IMS Final Project, Fall 2026)

This repository reproduces **DINOv2 SALAD** — *Optimal Transport Aggregation for
Visual Place Recognition* (Izquierdo & Civera, CVPR 2024,
[arXiv:2311.15937](https://arxiv.org/abs/2311.15937)) — for the Intelligent
Manufacturing Systems course. It is **not** the official repository
([serizba/salad](https://github.com/serizba/salad)). The upstream code is kept
unchanged except for one line in `main.py`; the original README is preserved in
[docs/ORIGINAL_README.md](docs/ORIGINAL_README.md).

**Result:** the reproduction succeeded. With the official checkpoint, R@1 is
within 0.5 of the reported values on all four benchmarks. Our model, trained
from scratch on one RTX 3090, is within 0.82 R@1 of the official checkpoint,
except Nordland (−2.79).

## Results (Recall@1 / @5 / @10, %, 322 × 322)

| Dataset | Reported | Official weights | Our reproduction (epoch 3) |
|---|---|---|---|
| Pitts250k-test | 95.1 / 98.5 / 99.1 | 95.10 / 98.59 / 99.17 | 94.88 / 98.51 / 99.21 |
| MSLS-val | 92.2 / 96.4 / 97.0 | 92.03 / 96.35 / 96.89 | 91.62 / 96.22 / 96.49 |
| Nordland | 76.0 / 89.2 / 92.0 | 76.49 / 89.35 / 91.99 | 73.70 / 88.22 / 92.14 |
| SPED | 92.1 / 96.2 / 96.5 | 92.09 / 96.05 / 96.54 | 91.27 / 95.55 / 96.87 |

"Reported" values come from the paper (Pitts250k-test, SPED) and the upstream
README (MSLS-val, Nordland). Every number is traced to its source in
[reproduction/experiments.csv](reproduction/experiments.csv); evaluation
evidence is in [reproduction/evidence/](reproduction/evidence/).

## Changes from the official setup
- `main.py`: training-time validation uses **Pittsburgh 30k only**
  (`msls_val` removed from `val_set_names`). This is the only code change.
- Evaluation batch size **64** instead of 256, because of system memory limits
  (command-line argument, no code change).
- Environment without xFormers and with `faiss-cpu` instead of `faiss-gpu`.
- Lightning checkpoints were converted to plain state dicts before `eval.py`
  ([scripts/extract_state_dict.py](scripts/extract_state_dict.py)).
- No changes to the model architecture, loss or training hyperparameters.

## What is in this repository

| Path | Content | Author |
|---|---|---|
| `reproduction/` | Reproduction record, experiment table, evidence, environment used | this project |
| `scripts/` | Checkpoint conversion and MSLS download helpers | this project |
| `docs/ORIGINAL_README.md` | Upstream README, unchanged | upstream |
| `main.py`, `eval.py`, `vpr_model.py`, `models/`, `dataloaders/`, `utils/` | SALAD training and evaluation code | upstream |
| `datasets/` | Evaluation image lists and ground truth (`.npy`), not images | upstream |

Datasets, checkpoints and logs are not committed (see `.gitignore`).

## Environment
- 1 × NVIDIA RTX 3090 (24 GB), Python 3.10, PyTorch 2.1.0 + CUDA 12.1,
  PyTorch Lightning 2.1.2
- Environment actually used:
  [reproduction/environment/A2GC-current.yml](reproduction/environment/A2GC-current.yml)
  (upstream declaration: [environment.yml](environment.yml))

```bash
conda env create -f reproduction/environment/A2GC-current.yml
conda activate A2GC
```

## Datasets
Images are downloaded separately and placed in `../data/` (next to this
repository).

| Dataset | Use | Download | Path |
|---|---|---|---|
| GSV-Cities | training | [gsv-cities](https://github.com/amaralibey/gsv-cities) | `../data/GSVCities/` |
| Pittsburgh | validation, evaluation | [Pittsburgh250k](https://data.ciirc.cvut.cz/public/projects/2015netVLAD/Pittsburgh250k/) | `../data/Pittsburgh/` |
| MSLS | evaluation | [mapillary_sls](https://github.com/FrederikWarburg/mapillary_sls) (registration required) | `../data/mapillary/train_val/{cph,sf}/` |
| Nordland, SPED | evaluation | [VPR-Bench](https://surfdrive.surf.nl/files/index.php/s/sbZRXzYe3l0v67W) | `../data/Nordland/`, `../data/SPEDTEST/` |

## How to reproduce

**Train** (4 epochs on GSV-Cities, about 36 minutes on one RTX 3090):
```bash
python3 main.py
python3 scripts/extract_state_dict.py \
  --src 'logs/lightning_logs/version_0/checkpoints/<epoch-3 checkpoint>.ckpt' \
  --dst weights/my_salad_ep03.ckpt
```

**Evaluate.** Download the official checkpoint
([Google Drive](https://drive.google.com/file/d/1u83Dmqmm1-uikOPr58IIhfIzDYwFxCy1/view?usp=sharing))
to `weights/dino_salad.ckpt`, then:
```bash
python3 eval.py --ckpt_path weights/dino_salad.ckpt --image_size 322 322 \
    --batch_size 64 --val_datasets pitts250k_test MSLS Nordland SPED
python3 eval.py --ckpt_path weights/my_salad_ep03.ckpt --image_size 322 322 \
    --batch_size 64 --val_datasets pitts250k_test MSLS Nordland SPED
```

The full reproduction record, including training curves and checkpoint
verification, is in [reproduction/README.md](reproduction/README.md).

## Acknowledgement and license
All model and training code is by Sergio Izquierdo and Javier Civera
([serizba/salad](https://github.com/serizba/salad)), released under the
[GNU GPLv3](LICENSE), which this repository keeps. Please cite the original
paper:

```bibtex
@InProceedings{Izquierdo_CVPR_2024_SALAD,
    author    = {Izquierdo, Sergio and Civera, Javier},
    title     = {Optimal Transport Aggregation for Visual Place Recognition},
    booktitle = {Proceedings of the IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR)},
    month     = {June},
    year      = {2024},
}
```
