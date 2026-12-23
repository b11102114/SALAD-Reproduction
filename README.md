# SALAD Reproduction

A reproduction study of **SALAD: Optimal Transport Aggregation for Visual Place Recognition** (CVPR 2024), conducted as the final project for the *Intelligent Manufacturing Systems* course.

## Overview

This project aims to understand how SALAD uses optimal transport-based feature assignment and aggregation to construct global descriptors for visual place recognition (VPR).


## Reproduction

The experiments follow the [official SALAD implementation](https://github.com/serizba/salad), without modifications to the model architecture.

### Results

Recall@K (%) on four VPR benchmarks.

| Method | MSLS-val R@1 | R@5 | R@10 | Nordland R@1 | R@5 | R@10 | Pitts250k-test R@1 | R@5 | R@10 | SPED R@1 | R@5 | R@10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Paper | 92.2 | 96.4 | 97.0 | 76.0 | 89.2 | 92.0 | 95.1 | 98.5 | 99.1 | 92.1 | 96.2 | 96.5 |
| Official Weights | 92.03 | 96.35 | 96.89 | 76.49 | 89.35 | 91.99 | 95.10 | 98.59 | 99.17 | 92.09 | 96.05 | 96.54 |
| Ours | 91.62 | 96.22 | 96.49 | 73.70 | 88.22 | 92.14 | 94.88 | 98.51 | 99.21 | 91.27 | 95.55 | 96.87 |

### Experiment Records

Training configuration and metrics are available in [reproduction/](reproduction/).

- [hparams.yaml](reproduction/hparams.yaml) — Training configuration.
- [metrics.csv](reproduction/metrics.csv) — Training and validation metrics.

## Reference

S. Izquierdo and J. Civera, "Optimal Transport Aggregation for Visual Place Recognition," CVPR 2024.

- [Paper](https://openaccess.thecvf.com/content/CVPR2024/html/Izquierdo_Optimal_Transport_Aggregation_for_Visual_Place_Recognition_CVPR_2024_paper.html)
- [Official Repository](https://github.com/serizba/salad)

The original implementation is licensed under GNU GPLv3, which is retained in this repository.
