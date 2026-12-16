# SALAD Reproduction Record

This directory records the reproducibility evidence currently present in this
working tree. It separates local experiment evidence from values copied from
the repository README. Unknown values are intentionally left unfilled.

## Evidence and provenance

| Source label | Meaning |
| --- | --- |
| `local_log` | Value read from a local log, metrics file, checkpoint inventory, or source configuration. |
| `official_readme` | Value reproduced from the repository's existing `README.md`; it is not treated as a local rerun. |
| `unknown` | Not established by the files currently available. |

Primary evidence files:

- Training entry point: [`../main.py`](../main.py)
- Evaluation entry point: [`../eval.py`](../eval.py)
- Environment definition: [`../environment.yml`](../environment.yml)
- Tracked hyperparameter evidence snapshot: [`evidence/hparams.yaml`](evidence/hparams.yaml), copied from `logs/lightning_logs/version_0/hparams.yaml`
- Local-only training log: `train_salad.log`
- Tracked structured-metrics evidence snapshot: [`evidence/metrics.csv`](evidence/metrics.csv), copied from `logs/lightning_logs/version_0/metrics.csv`
- Local-only checkpoints: `logs/lightning_logs/version_0/checkpoints/`
- Evaluation index and ground-truth files: [`../datasets/`](../datasets)
- Experiment table: [`experiments.csv`](experiments.csv)

The repository currently has an existing user modification in `main.py`.
The selected evidence files are byte-identical copies of their originals,
verified by SHA-256. The originals remain in `logs/` and were not changed. The
full terminal log and checkpoints remain local-only. Evidence SHA-256: hparams
`637daf812627c7ee4978c4d4f7a101313ec376fcb2765b18b256bdd77f24ace5`; metrics
`08b6b7c19ce5c5c2e54f80015f71961ee05069edfe8e0d460522bc6de6cdbce3`. No
experiment output was regenerated while preparing this record.

## Git and licensing context

- Branch at audit time: `main`
- HEAD at audit time: `6aede13a3f6c25750bf7fde10209c06cb73060bb`
- Remote: `https://github.com/serizba/salad.git`
- Upstream repository identified by the configured remote: `serizba/salad`
- License file: [`../LICENSE`](../LICENSE), GNU General Public License v3
- Current working-tree changes are not included in the upstream commit claim.

## Environment

The checked-in [`environment.yml`](../environment.yml) defines:

- environment name: `salad`
- Python 3.10
- PyTorch 2.1.0
- PyTorch CUDA 12.1
- torchvision 0.16.0
- xformers
- faiss-gpu 1.7.2
- pandas 2.1.3
- pytorch-lightning 2.1.2
- pytorch-metric-learning 2.3.0
- torchmetrics 1.2.0

The local training log reports execution from `/home/user/miniconda3/envs/A2GC`
on an NVIDIA GeForce RTX 3090 with CUDA available. The complete A2GC package
export is not present, so the relationship between the checked-in `salad`
definition and the actual A2GC environment remains unresolved.

## Dataset configuration

### Training

The training loader uses the hard-coded path `../data/GSVCities/`. The local
training log reports 23 cities, 62,514 places, and 524,701 images. The run used
batch size 60 places × 4 images, 224 × 224 inputs, 10 workers, and the city list
stored in `hparams.yaml`.

The required external path was not present at audit time, so training is not
currently rerunnable from this checkout alone.

### Evaluation indexes

The `.npy` files under [`../datasets/`](../datasets) contain local image-name
indexes and ground truth. Their recorded counts are:

| Dataset/split | References | Queries | Ground truth | Source |
| --- | ---: | ---: | ---: | --- |
| Pittsburgh 30k val | 10,000 | 7,608 | 7,608 | `local_log` |
| Pittsburgh 30k test | 10,000 | 6,816 | 6,816 | `local_log` |
| Pittsburgh 250k test | 83,952 | 8,280 | 8,280 | `local_log` |
| MSLS val | 18,871 | 740 selected by qIdx | 740 | `local_log` |
| MSLS test | 36,565 | 11,135 | — | `local_log` |
| Nordland | 27,592 | 2,760 | 2,760 | `local_log` |
| SPED | 607 | 607 | 607 | `local_log` |

The corresponding external image roots (`/home/user/data/GSVCities`,
`../data/Pittsburgh`, `../data/mapillary`, `../data/Nordland`, and
`../data/SPEDTEST`) were not present during the audit. The index files alone are
therefore insufficient to rerun evaluation.

## Training and evaluation commands

The repository README documents training with:

```bash
python3 main.py
```

The repository README specifies evaluation with:

```bash
python3 eval.py \
  --ckpt_path weights/dino_salad.ckpt \
  --image_size 322 322 \
  --batch_size 256 \
  --val_datasets MSLS Nordland
```

The exact shell invocation is not captured in the available local evidence.
The local training configuration used one GPU, four epochs, 16-bit mixed
precision, AdamW, learning rate `6e-5`, SALAD with 64 clusters, and validation
sets `pitts30k_val` and `pitts30k_test`.

## Reproduction progress

| Item | Status | Source / limitation |
| --- | --- | --- |
| Training run and configuration recorded | Complete | `local_log`; exact shell invocation is unknown |
| Four training epochs completed | Complete | `local_log` |
| Pittsburgh validation during training | Complete | `local_log` |
| MSLS validation rerun | Not confirmed | No local evaluation log |
| MSLS challenge/test evaluation | Not confirmed | Test ground truth is absent |
| Nordland rerun | Not confirmed | No local evaluation log and image root absent |
| SPED rerun | Not confirmed | No local evaluation log and image root absent |
| Exact A2GC package manifest | Missing | Not present in checkout |
| Seed and exact command history | Missing | Not recorded in available files |

## Local experiment results

The structured local metrics file records Recall@1, Recall@5, and Recall@10
for the two validation sets at the end of each epoch. Values below are shown
as percentages; the CSV preserves the corresponding source rows and labels
them `local_log`.

| Epoch | pitts30k val R@1 | R@5 | R@10 | pitts30k test R@1 | R@5 | R@10 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 93.769716 | 98.790747 | 99.566246 | 91.769366 | 95.892019 | 97.139085 |
| 1 | 94.702944 | 99.145636 | 99.671399 | 91.710681 | 95.848005 | 97.183099 |
| 2 | 94.545216 | 98.974763 | 99.605678 | 91.505282 | 95.715962 | 97.300469 |
| 3 | 94.702944 | 99.014196 | 99.553102 | 91.505282 | 95.877347 | 97.168427 |

Only these three metrics are copied from `metrics.csv`; other Recall@K values
printed in the text log are not duplicated here because they are not present
in the structured metrics file.

## Checkpoints and weights

The Lightning run produced three top checkpoints and `last.ckpt` under the
local-only path `logs/lightning_logs/version_0/checkpoints/`. Additional local
files exist under `weights/`:

- `dino_salad.ckpt`
- `my_salad_ep01.ckpt`
- `my_salad_ep03.ckpt`

The provenance and evaluation results for the `my_salad_*` files are not
recorded in the available evidence. They must not be presented as equivalent
to the official model without a matching command and evaluation log.

## Official README results

These values are copied from the existing repository README and are labelled
`official_readme`; they are not local reproduction results:

| Dataset | R@1 | R@5 | R@10 | Source |
| --- | ---: | ---: | ---: | --- |
| MSLS Challenge | 75.0 | 88.8 | 91.3 | `official_readme` |
| MSLS Val | 92.2 | 96.4 | 97.0 | `official_readme` |
| Nordland | 76.0 | 89.2 | 92.0 | `official_readme` |

There is no like-for-like local result for these three datasets in the current
evidence, so no claim of paper-level reproduction is made.

## GitHub inclusion plan

### Suitable for version control

- Python source under the repository root, `dataloaders/`, `models/`, and `utils/`
- [`README.md`](../README.md)
- [`environment.yml`](../environment.yml)
- [`LICENSE`](../LICENSE)
- [`hubconf.py`](../hubconf.py)
- Small static assets under [`../assets/`](../assets)
- [`reproduction/README.md`](README.md)
- [`reproduction/experiments.csv`](experiments.csv)
- Small, deliberately selected metadata or ground-truth indexes, subject to
  dataset redistribution terms

### Keep out of GitHub by default

- Raw image datasets and local data mounts
- Full generated training logs and Lightning checkpoint directories; include
  only the reviewed snapshots under [`evidence/`](evidence/)
- Checkpoints and model weights unless a deliberate release policy is approved
- Python caches and temporary files
- Secrets and local environment files

The root `.gitignore` explicitly covers `/logs/`, `/weights/`, model weight
extensions, prediction files, `/data/`, and raw/image dataset directories.
Existing tracked files are not removed or untracked by this change. The two
selected evidence files are kept under `reproduction/evidence/`; the full
training log, checkpoints, and model weights should stay excluded.

## Known limitations and next actions

1. Export the actual A2GC environment without modifying the repository.
2. Restore or document the external dataset roots before any rerun.
3. Record exact commands, seed, GPU, commit, checkpoint, and dataset split for
   each future evaluation.
4. Run MSLS, Nordland, and SPED evaluation only after their image roots and
   evaluation evidence are available.
5. Review dataset redistribution terms before adding any `.npy` or image data
   to a public GitHub repository.
6. The existing `main.py` modification restricts training-time validation to
   `pitts30k_val` and `pitts30k_test`; the associated local hparams list the
   same two sets. It is included as a reviewed reproduction configuration.
