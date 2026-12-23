# SALAD Reproduction Record

This directory records the reproducibility evidence currently present in this
working tree. It separates local experiment evidence from values in the
preserved upstream README and cited paper. Unknown values are intentionally
left unfilled.

## Summary

**Reproduction succeeded.** With the official checkpoint, R@1 is within
0.5 of the reported values on all four datasets (Pitts250k-test 95.10 vs
95.1, MSLS-val 92.03 vs 92.2, Nordland 76.49 vs 76.0, SPED 92.09 vs 92.1).
The locally trained epoch-3 model is slightly lower than the official
checkpoint in R@1 (Pitts250k-test −0.22, MSLS-val −0.41, SPED −0.82,
Nordland −2.79). See the [local evaluation evidence](#322322-evaluation-results),
[paper-source section](#paper-results-paper), and
[checkpoint comparison](evidence/checkpoint_state_dict_comparison.md).

| Dataset / split | Model / source | R@1 | R@5 | R@10 | Evidence source |
| --- | --- | ---: | ---: | ---: | --- |
| Pitts250k-test | Paper DINOv2 SALAD | 95.1 | 98.5 | 99.1 | `paper` |
| Pitts250k-test | Official `dino_salad.ckpt` | 95.10 | 98.59 | 99.17 | `local_log` |
| Pitts250k-test | Local `my_salad_ep03.ckpt` | 94.88 | 98.51 | 99.21 | `local_log` |
| MSLS-val | Preserved upstream README | 92.2 | 96.4 | 97.0 | `official_readme` |
| MSLS-val | Official `dino_salad.ckpt` | 92.03 | 96.35 | 96.89 | `local_log` |
| MSLS-val | Local `my_salad_ep03.ckpt` | 91.62 | 96.22 | 96.49 | `local_log` |
| Nordland | Preserved upstream README | 76.0 | 89.2 | 92.0 | `official_readme` |
| Nordland | Official `dino_salad.ckpt` | 76.49 | 89.35 | 91.99 | `local_log` |
| Nordland | Local `my_salad_ep03.ckpt` | 73.70 | 88.22 | 92.14 | `local_log` |
| SPED | Paper DINOv2 SALAD | 92.1 | 96.2 | 96.5 | `paper` |
| SPED | Official `dino_salad.ckpt` | 92.09 | 96.05 | 96.54 | `local_log` |
| SPED | Local `my_salad_ep03.ckpt` | 91.27 | 95.55 | 96.87 | `local_log` |

## Evidence and provenance

| Source label | Meaning |
| --- | --- |
| `local_log` | Value read from a local log, metrics file, checkpoint inventory, or source configuration. |
| `official_readme` | Value reproduced from the preserved upstream [`docs/ORIGINAL_README.md`](../docs/ORIGINAL_README.md); it is not treated as a local rerun. |
| `paper` | Value read from Table 1 of SALAD, arXiv:2311.15937v1. |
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
- Evaluation evidence snapshots: [official DINO SALAD](evidence/official_dino_salad_322.md), [local epoch-3 model](evidence/my_salad_ep03_322.md), and [checkpoint state-dict comparison](evidence/checkpoint_state_dict_comparison.md)

The repository currently has an existing user modification in `main.py`.
The selected evidence files are byte-identical copies of their originals,
verified by SHA-256. The originals remain in `logs/` and were not changed. The
full terminal logs and checkpoints remain local-only. Evidence SHA-256: hparams
`637daf812627c7ee4978c4d4f7a101313ec376fcb2765b18b256bdd77f24ace5`; metrics
`08b6b7c19ce5c5c2e54f80015f71961ee05069edfe8e0d460522bc6de6cdbce3`. No
experiment output was regenerated while preparing this record.

## Git and licensing context

- Branch at initial audit: `main`
- Upstream baseline at initial audit: `6aede13a3f6c25750bf7fde10209c06cb73060bb`
- Current remotes: `upstream` → `https://github.com/serizba/salad.git`; `origin` → `https://github.com/b11102114/SALAD-Reproduction.git`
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

### Historical training environment evidence

The local-only historical [`train_salad.log`](../train_salad.log) identifies
Python 3.10 site-package paths under `/home/user/miniconda3/envs/A2GC`, an
NVIDIA GeForce RTX 3090, and CUDA availability at training time. It also reports
that xFormers was unavailable to the DINOv2 runtime. These are historical
observations only; the log does not record package version numbers and does not
establish that the environment still exists on the current host.

### Current A2GC environment inspection (2026-12-16)

The earlier sandbox-only search could not see `/home/user/miniconda3`; that
result reflected sandbox filesystem isolation, not host absence. Using the
approved read-only sandbox-external query on `user-hislab`, Conda reported
`/home/user/miniconda3/envs/A2GC` as present. The complete package snapshot is
[`environment/A2GC-current.yml`](environment/A2GC-current.yml), exported with
`conda env export --name A2GC --no-builds`. Its machine-specific `prefix` was
removed; no package or Conda setting was changed. The export was reviewed and
contains no credentials or private package URLs.

| Component | Author `environment.yml` | Installed in A2GC | Comparison |
| --- | --- | --- | --- |
| Python | 3.10 | 3.10.22 | Same minor; patch version is pinned in current snapshot |
| PyTorch | 2.1.0 | 2.1.0+cu121 | Same upstream version; CUDA 12.1 build |
| CUDA | `pytorch-cuda=12.1` | PyTorch build `cu121`; host `nvidia-smi` reports driver 580.196.07 and CUDA 13.0 | Runtime build and host driver report are distinct |
| torchvision | 0.16.0 | 0.16.0+cu121 | Same upstream version; CUDA 12.1 build |
| PyTorch Lightning | 2.1.2 | 2.1.2 | Match |
| xformers | Declared, unpinned | Not listed in A2GC package inventory | Missing from current environment; historical log also says unavailable |
| FAISS | `faiss-gpu=1.7.2` | `faiss-cpu=1.8.0` | CPU package and version differ from author declaration; no FAISS GPU package listed |
| pandas | 2.1.3 | 2.1.3 | Match |
| pytorch-metric-learning | 2.3.0 | 2.3.0 | Match |
| torchmetrics | 1.2.0 | 1.2.0 | Match |
| prettytable | 3.9.0 | 3.9.0 | Match |

The GPU query reported an NVIDIA GeForce RTX 3090. The installed-package
inventory came from `conda list --name A2GC`; absence statements above refer to
that inventory on the host, not to the sandbox view.

## Dataset configuration

### Training

The training loader uses the hard-coded path `../data/GSVCities/`. The local
training log reports 23 cities, 62,514 places, and 524,701 images. The run used
batch size 60 places × 4 images, 224 × 224 inputs, 10 workers, and the city list
stored in `hparams.yaml`.

The configured training root resolves from the project working directory to
`/home/user/data/GSVCities`. A sandbox query could not see `/home/user/data`,
but an approved host-side read-only check confirmed the root and both
`Dataframes/` and `Images/` directories exist. `Dataframes/` contains CSVs for
the 23 configured cities. This confirms expected directories, not integrity or
completeness of every image file.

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

Host-side read-only checks confirmed the configured image roots and expected
top-level structure:

| Dataset | Resolved root | Host check | Sandbox check |
| --- | --- | --- | --- |
| GSV-Cities | `/home/user/data/GSVCities` | Present; `Dataframes/`, `Images/` present, and 23 city CSVs observed | `/home/user/data` not visible; sandbox returned “No such file or directory” |
| Pittsburgh | `/home/user/data/Pittsburgh` | Present; `datasets/`, `queries_real/`, and numbered image directories observed | Not visible under `/home/user/data` |
| MSLS / Mapillary | `/home/user/data/mapillary` | Present; `train_val/` with `sf/` and `cph/` observed | Not visible under `/home/user/data` |
| Nordland | `/home/user/data/Nordland` | Present; `ref/` and `query/` observed | Not visible under `/home/user/data` |
| SPED | `/home/user/data/SPEDTEST` | Present; `ref/` and `query/` observed | Not visible under `/home/user/data` |

The dataset indexes and ground truth under the repository's `datasets/` are
separately present in the project workspace. Sandbox “No such file or
directory” results for `/home/user/data` were an isolated filesystem view, not
evidence that host datasets are missing. Directory presence alone does not
verify every image or dataset file.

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
| 322×322 official-model evaluation | Complete | `local_log`; full output retained in ignored local `../logs/eval/`; snapshot linked above |
| 322×322 local epoch-3 evaluation | Complete | `local_log`; state dict matched epoch-3 Lightning checkpoint |
| MSLS challenge/test evaluation | Not confirmed | Test ground truth is absent |
| Nordland evaluation | Complete | `local_log`; host image root confirmed present |
| SPED evaluation | Complete | `local_log`; host image root confirmed present |
| Current A2GC package snapshot | Complete | Host-side `conda env export`; sanitized file linked above |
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

The `weights/my_salad_ep01.ckpt` and `weights/my_salad_ep03.ckpt` state dicts
were compared against their epoch-1 and epoch-3 Lightning checkpoints. Each
pair had 188 identical keys and tensors (shape, dtype, and values); see the
[comparison snapshot](evidence/checkpoint_state_dict_comparison.md). This
confirms matching contents, not the historical command used to create them.

## 322×322 evaluation results

Both runs used A2GC, an NVIDIA GeForce RTX 3090, Git commit
`1d91ee7da3440d362ead059e704a2e99de2a9b0b`, image size 322×322, batch size 64,
and datasets `pitts250k_test MSLS Nordland SPED`. Full output remains local in
ignored `logs/eval/`; compact snapshots give source paths and SHA-256 hashes.

| Model | Dataset/split | R@1 | R@5 | R@10 | Source |
| --- | --- | ---: | ---: | ---: | --- |
| Official `dino_salad.ckpt` | Pitts250k-test | 95.10 | 98.59 | 99.17 | `local_log` |
| Official `dino_salad.ckpt` | MSLS-val | 92.03 | 96.35 | 96.89 | `local_log` |
| Official `dino_salad.ckpt` | Nordland | 76.49 | 89.35 | 91.99 | `local_log` |
| Official `dino_salad.ckpt` | SPED | 92.09 | 96.05 | 96.54 | `local_log` |
| Local `my_salad_ep03.ckpt` | Pitts250k-test | 94.88 | 98.51 | 99.21 | `local_log` |
| Local `my_salad_ep03.ckpt` | MSLS-val | 91.62 | 96.22 | 96.49 | `local_log` |
| Local `my_salad_ep03.ckpt` | Nordland | 73.70 | 88.22 | 92.14 | `local_log` |
| Local `my_salad_ep03.ckpt` | SPED | 91.27 | 95.55 | 96.87 | `local_log` |

## Paper results (`paper`)

Table 1 of [arXiv:2311.15937v1](https://arxiv.org/html/2311.15937v1) reports
the following DINOv2 SALAD metrics; these are paper values, not local reruns.

| Dataset/split | R@1 | R@5 | R@10 | Source |
| --- | ---: | ---: | ---: | --- |
| Pitts250k-test | 95.1 | 98.5 | 99.1 | `paper` |
| SPED | 92.1 | 96.2 | 96.5 | `paper` |

## Official README results

These values are copied from the preserved upstream README in
[`../docs/ORIGINAL_README.md`](../docs/ORIGINAL_README.md) and are labelled
`official_readme`; they are not local reproduction results:

| Dataset | R@1 | R@5 | R@10 | Source |
| --- | ---: | ---: | ---: | --- |
| MSLS Challenge | 75.0 | 88.8 | 91.3 | `official_readme` |
| MSLS Val | 92.2 | 96.4 | 97.0 | `official_readme` |
| Nordland | 76.0 | 89.2 | 92.0 | `official_readme` |

MSLS Challenge remains without a local rerun because its test ground truth is
absent. Paper values are not substituted for local measurements.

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

1. The evaluation commands did not record a random seed; this remains unknown.
2. Review dataset redistribution terms before adding any `.npy` or image data
   to a public GitHub repository.
3. The existing `main.py` modification restricts training-time validation to
   `pitts30k_val` and `pitts30k_test`; the associated local hparams list the
   same two sets. It is included as a reviewed reproduction configuration.
