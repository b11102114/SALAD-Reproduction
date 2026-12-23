# SALAD Reproduction (IMS Final Project, Fall 2026)

This repository reproduces **DINOv2 SALAD** (Izquierdo & Civera, CVPR 2024;
[official code](https://github.com/serizba/salad)) for the Intelligent
Manufacturing Systems course. It is not the official repository.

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

Paper values are from the DINOv2 SALAD (8192 + 256) row of the original paper.
Single training run; the R@1 gap on Nordland (−2.30 pp) has not been investigated further.

## How to reproduce

**1. Environment.** The environment actually used is
[reproduction/environment/A2GC-current.yml](reproduction/environment/A2GC-current.yml)
(no xFormers, `faiss-cpu` instead of `faiss-gpu`).
```bash
conda env create -f reproduction/environment/A2GC-current.yml
conda activate A2GC
```

**2. Datasets.** Download the images and place them next to this repository
in `../data/` (GSV-Cities for training; Pittsburgh, MSLS, Nordland, SPED for
evaluation). Download links and paths are in
[docs/ORIGINAL_README.md](docs/ORIGINAL_README.md) and
[reproduction/README.md](reproduction/README.md).

**3. Train** (4 epochs, about 36 minutes on one RTX 3090), then convert the
Lightning checkpoint for `eval.py`:
```bash
python3 main.py
python3 scripts/extract_state_dict.py \
  --src 'logs/lightning_logs/version_0/checkpoints/<epoch-3>.ckpt' \
  --dst weights/my_salad_ep03.ckpt
```

**4. Evaluate.** Download the
[official checkpoint](https://drive.google.com/file/d/1u83Dmqmm1-uikOPr58IIhfIzDYwFxCy1/view?usp=sharing)
to `weights/dino_salad.ckpt`, then run:
```bash
python3 eval.py --ckpt_path weights/dino_salad.ckpt --image_size 322 322 \
    --batch_size 64 --val_datasets pitts250k_test MSLS Nordland SPED
python3 eval.py --ckpt_path weights/my_salad_ep03.ckpt --image_size 322 322 \
    --batch_size 64 --val_datasets pitts250k_test MSLS Nordland SPED
```

## License and acknowledgement
The model and training code are by Sergio Izquierdo and Javier Civera
([serizba/salad](https://github.com/serizba/salad)) and are released under the
[GNU GPLv3](LICENSE). This repository keeps the same license. The only code
change is one line in `main.py` (validation sets). If you use this work,
please cite the original paper:

```bibtex
@InProceedings{Izquierdo_CVPR_2024_SALAD,
    author    = {Izquierdo, Sergio and Civera, Javier},
    title     = {Optimal Transport Aggregation for Visual Place Recognition},
    booktitle = {Proceedings of the IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR)},
    month     = {June},
    year      = {2024},
}
```
