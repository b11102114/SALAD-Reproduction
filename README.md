# SALAD Reproduction (IMS Final Project, Fall 2026)

Reproduction of **DINOv2 SALAD** (Izquierdo & Civera, CVPR 2024;
[official code](https://github.com/serizba/salad)) for the Intelligent
Manufacturing Systems course. This is not the official repository.

## Changes from the official setup
- Training-time validation uses **Pittsburgh 30k only** (one line in `main.py`).
- Evaluation batch size **64** (memory limit).
- Lightning checkpoints converted to state dicts for `eval.py`.
- No changes to the model or training hyperparameters.

## Results (R@1 / R@5 / R@10, %, 322 × 322)

| Dataset | Reported | Official weights | Ours (epoch 3) |
|---|---|---|---|
| Pitts250k-test | 95.1 / 98.5 / 99.1 | 95.10 / 98.59 / 99.17 | 94.88 / 98.51 / 99.21 |
| MSLS-val | 92.2 / 96.4 / 97.0 | 92.03 / 96.35 / 96.89 | 91.62 / 96.22 / 96.49 |
| Nordland | 76.0 / 89.2 / 92.0 | 76.49 / 89.35 / 91.99 | 73.70 / 88.22 / 92.14 |
| SPED | 92.1 / 96.2 / 96.5 | 92.09 / 96.05 / 96.54 | 91.27 / 95.55 / 96.87 |

Reported values are from the original paper and official README. Official
weights reproduce them within 0.5 R@1. Our single training run is within
0.82 R@1 of the official weights, except Nordland (−2.79). Details and
evidence: [reproduction/](reproduction/README.md).

## How to reproduce
Hardware: 1 × RTX 3090 (24 GB), PyTorch 2.1.0, CUDA 12.1.

**1. Environment**
```bash
conda env create -f reproduction/environment/salad.yml
conda activate salad
```

**2. Datasets.** Place images in `../data/` (GSV-Cities for training;
Pittsburgh, MSLS, Nordland, SPED for evaluation). Links are in
[docs/ORIGINAL_README.md](docs/ORIGINAL_README.md).

**3. Train** (4 epochs, about 36 min) and convert the checkpoint:
```bash
python3 main.py
python3 scripts/extract_state_dict.py \
  --src 'logs/lightning_logs/version_0/checkpoints/<epoch-3>.ckpt' \
  --dst weights/my_salad_ep03.ckpt
```

**4. Evaluate.** Download the
[official checkpoint](https://drive.google.com/file/d/1u83Dmqmm1-uikOPr58IIhfIzDYwFxCy1/view?usp=sharing)
to `weights/dino_salad.ckpt`, then:
```bash
python3 eval.py --ckpt_path weights/dino_salad.ckpt --image_size 322 322 \
    --batch_size 64 --val_datasets pitts250k_test MSLS Nordland SPED
```
Replace the checkpoint with `weights/my_salad_ep03.ckpt` to evaluate our model.

## License and citation
Code by Sergio Izquierdo and Javier Civera
([serizba/salad](https://github.com/serizba/salad)), released under
[GNU GPLv3](LICENSE); this repository keeps the same license.

```bibtex
@InProceedings{Izquierdo_CVPR_2024_SALAD,
    author    = {Izquierdo, Sergio and Civera, Javier},
    title     = {Optimal Transport Aggregation for Visual Place Recognition},
    booktitle = {Proceedings of the IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR)},
    year      = {2024},
}
```
