# SALAD Reproduction

## Overview

This repository preserves and documents a local reproduction of **DINOv2
SALAD**, authored by Sergio Izquierdo and Javier Civera. The paper is [Optimal
Transport Aggregation for Visual Place Recognition (arXiv:2311.15937)](https://arxiv.org/abs/2311.15937).
The upstream source and its [GNU GPLv3 license](LICENSE) are retained. The
original upstream README is preserved at [docs/ORIGINAL_README.md](docs/ORIGINAL_README.md).

## Results

Recall values are percentages. `paper` values are only shown where the tracked
paper-source record contains them; `—` means no paper value is recorded in
this repository evidence, not a zero. Local evaluations used `eval.py`,
322×322 images and batch size 64. Sources: `paper` = linked arXiv paper;
`local_log` = local evaluation logs summarized in
[`reproduction/evidence/`](reproduction/evidence/).

| Dataset / split | Model / source | R@1 | R@5 | R@10 | Evidence source |
| --- | --- | ---: | ---: | ---: | --- |
| Pitts250k-test | Paper DINOv2 SALAD | 95.1 | 98.5 | 99.1 | `paper` |
| Pitts250k-test | Official `dino_salad.ckpt` | 95.10 | 98.59 | 99.17 | `local_log` |
| Pitts250k-test | Local `my_salad_ep03.ckpt` | 94.88 | 98.51 | 99.21 | `local_log` |
| MSLS-val | Paper result not recorded here | — | — | — | `unknown` |
| MSLS-val | Preserved upstream README | 92.2 | 96.4 | 97.0 | `official_readme` |
| MSLS-val | Official `dino_salad.ckpt` | 92.03 | 96.35 | 96.89 | `local_log` |
| MSLS-val | Local `my_salad_ep03.ckpt` | 91.62 | 96.22 | 96.49 | `local_log` |
| Nordland | Paper result not recorded here | — | — | — | `unknown` |
| Nordland | Preserved upstream README | 76.0 | 89.2 | 92.0 | `official_readme` |
| Nordland | Official `dino_salad.ckpt` | 76.49 | 89.35 | 91.99 | `local_log` |
| Nordland | Local `my_salad_ep03.ckpt` | 73.70 | 88.22 | 92.14 | `local_log` |
| SPED | Paper DINOv2 SALAD | 92.1 | 96.2 | 96.5 | `paper` |
| SPED | Official `dino_salad.ckpt` | 92.09 | 96.05 | 96.54 | `local_log` |
| SPED | Local `my_salad_ep03.ckpt` | 91.27 | 95.55 | 96.87 | `local_log` |

Compared with the official checkpoint evaluation, the locally trained epoch-3
model has lower R@1 and R@5 on all four datasets; R@10 is mixed across datasets.
The paper row is kept distinct from both local evaluations.

## Repository Structure

```text
.
├── dataloaders/                 # Dataset readers and configured image roots
├── datasets/                    # Evaluation indexes and ground truth (not raw images)
├── docs/ORIGINAL_README.md      # Preserved upstream README
├── models/  utils/              # SALAD model and helper code
├── reproduction/                # Results, environment snapshot, evidence and CSV
├── scripts/                     # Checkpoint and MSLS helper scripts
├── logs/                         # Local-only logs; ignored by Git
└── weights/                      # Local-only checkpoints; ignored by Git
```

## Environment Setup

The recorded evaluations ran in the host Conda environment `A2GC`. Its
sanitized package export is [reproduction/environment/A2GC-current.yml](reproduction/environment/A2GC-current.yml).
The compared versions are sourced from that snapshot and the upstream
[`environment.yml`](environment.yml):

| Component | A2GC used here | Upstream declaration |
| --- | --- | --- |
| Python | 3.10.22 | 3.10 |
| PyTorch | 2.1.0+cu121 | 2.1.0 with CUDA 12.1 |
| torchvision | 0.16.0+cu121 | 0.16.0 |
| Lightning | 2.1.2 | 2.1.2 |
| xformers | Not installed/listed | Declared, unpinned |
| FAISS | faiss-cpu 1.8.0 | faiss-gpu 1.7.2 |

The host inventory recorded an NVIDIA RTX 3090 and driver 580.196.07 (the
`nvidia-smi` CUDA report was 13.0; PyTorch uses a cu121 build). To select the
existing environment:

```bash
conda activate A2GC
```

The upstream environment can instead be created with `conda env create -f environment.yml`; that is not the environment used for the recorded local
evaluation. See [reproduction/README.md](reproduction/README.md#environment)
for provenance and details.

## Dataset Setup

The Python loaders expect data outside the repository at `../data/` when
commands are run from the repository root. Dataset download links below are
those recorded in the preserved upstream README or loader source; follow each
dataset's terms and instructions. The repository contains evaluation indexes
and ground truth under `datasets/`, not the raw image collections.

| Dataset | Recorded download source | Expected path from repository root |
| --- | --- | --- |
| GSV-Cities (training) | [GSV-Cities project](https://github.com/amaralibey/gsv-cities) | `../data/GSVCities/Dataframes/` and `../data/GSVCities/Images/` |
| MSLS / Mapillary (validation) | [mapillary_sls](https://github.com/FrederikWarburg/mapillary_sls) | `../data/mapillary/train_val/{cph,sf}/` |
| Pittsburgh | [Pittsburgh250k download](https://data.ciirc.cvut.cz/public/projects/2015netVLAD/Pittsburgh250k/) | `../data/Pittsburgh/` |
| Nordland | [VPR-Bench shared dataset](https://surfdrive.surf.nl/files/index.php/s/sbZRXzYe3l0v67W) | `../data/Nordland/ref/` and `../data/Nordland/query/` |
| SPED | [VPR-Bench shared dataset](https://surfdrive.surf.nl/files/index.php/s/sbZRXzYe3l0v67W) | `../data/SPEDTEST/ref/` and `../data/SPEDTEST/query/` |

The MSLS helper [scripts/get_msls.sh](scripts/get_msls.sh) is refactored from
the host's `/home/user/data/mapillary/get_msls.sh` (source SHA-256:
`51fabbd599a76e6ad26034d0873e95bf767b2af26d06d6158220c6b9a829a9f1`). It
expects a locally obtained `msls_links.txt` at `../data/mapillary/` (or the
path in `MSLS_LINKS_FILE`); that link list is intentionally not committed.
The script follows the discovered helper's lines 2–7 and extracts only the
`cph` and `sf` members. It retains downloaded archives and skips overwriting
existing extracted files. Run it from the repository root after reviewing
the link list:

```bash
bash scripts/get_msls.sh
```

Training and evaluation roots were confirmed present on the host during the
recorded audit; sandbox invisibility is not evidence of absence. Verify paths
on the machine where a future run will execute. Dataset redistribution rights
are separate from the repository's code license.

## Training

From the repository root, with `A2GC` active and GSV-Cities arranged as above:

```bash
conda activate A2GC
python3 main.py
```

`main.py` configures four epochs, 224×224 training images, batch size 60
places × 4 images, and validation on `pitts30k_val` and `pitts30k_test`.
Training outputs are written under `logs/` and remain local-only. The exact
historical shell invocation and random seed are not recorded; this is the
repository training entry point, not a claim about an unrecorded invocation.

## Evaluation

The upstream README provides the official `dino_salad` checkpoint at [this
Google Drive link](https://drive.google.com/file/d/1u83Dmqmm1-uikOPr58IIhfIzDYwFxCy1/view?usp=sharing).
Place the downloaded file at `weights/dino_salad.ckpt`. The local evaluated
file SHA-256 is recorded in its [evidence snapshot](reproduction/evidence/official_dino_salad_322.md).

The local epoch-3 file is a state-dict-only checkpoint. The standalone
conversion helper extracts `state_dict` from a trusted Lightning checkpoint
and refuses to overwrite an existing destination unless `--overwrite` is
explicitly passed. Example for the recorded epoch-3 checkpoint:

```bash
python3 scripts/extract_state_dict.py \
  --src 'logs/lightning_logs/version_0/checkpoints/dinov2_vitb14_(03)_R1[0.9470]_R5[0.9901].ckpt' \
  --dst weights/my_salad_ep03.ckpt
```

The local state-dict comparison confirms all 188 keys and tensor values match
the epoch-3 Lightning checkpoint; the historical extraction command itself
was not captured. Do not load checkpoints from untrusted sources: PyTorch
checkpoint loading uses pickle.

Recorded evaluation commands (A2GC, 322×322, batch size 64):

```bash
mkdir -p logs/eval
python3 eval.py --ckpt_path weights/dino_salad.ckpt --image_size 322 322 --batch_size 64 --val_datasets pitts250k_test MSLS Nordland SPED 2>&1 | tee logs/eval/official_dino_salad_322.log
python3 eval.py --ckpt_path weights/my_salad_ep03.ckpt --image_size 322 322 --batch_size 64 --val_datasets pitts250k_test MSLS Nordland SPED 2>&1 | tee logs/eval/my_salad_ep03_322.log
```

The full logs are local-only and ignored by Git. Compact evidence snapshots
record their SHA-256 hashes and metrics. Evaluation commands use Pittsburgh
250k test, MSLS validation, Nordland, and SPED; they do not evaluate MSLS
challenge/test.

## Reproduction Records

See [reproduction/README.md](reproduction/README.md) for experiment provenance,
environment/dataset audit, known limitations, and linked evidence. The
machine-readable metrics table is [reproduction/experiments.csv](reproduction/experiments.csv).

## Acknowledgement

The code, model, and original research are by [Sergio Izquierdo and Javier
Civera](https://github.com/serizba/salad). The upstream repository is
[serizba/salad](https://github.com/serizba/salad); its original README is
preserved in [docs/ORIGINAL_README.md](docs/ORIGINAL_README.md). The upstream
README also acknowledges [MixVPR](https://github.com/amaralibey/MixVPR),
[GSV-Cities](https://github.com/amaralibey/gsv-cities), and
[DINOv2](https://github.com/facebookresearch/dinov2).
