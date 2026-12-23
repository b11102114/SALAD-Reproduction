# SALAD Reproduction

A reproduction study of **SALAD: Optimal Transport Aggregation for Visual Place Recognition** (CVPR 2024), conducted as the final project for the *Intelligent Manufacturing Systems* course.

## Overview

This project aims to understand how SALAD uses optimal transport-based feature assignment and aggregation to construct global descriptors for visual place recognition (VPR).


## Reproduction

The experiments follow the [official SALAD implementation](https://github.com/serizba/salad), without modifications to the model architecture.

### Results

Recall@K (%) on four VPR benchmarks.


<table>
  <thead>
    <tr>
      <th rowspan="2">Method</th>
      <th colspan="3">MSLS Val</th>
      <th colspan="3">Nordland</th>
      <th colspan="3">Pitts250k-test</th>
      <th colspan="3">SPED</th>
    </tr>
    <tr>
      <th>R@1</th><th>R@5</th><th>R@10</th>
      <th>R@1</th><th>R@5</th><th>R@10</th>
      <th>R@1</th><th>R@5</th><th>R@10</th>
      <th>R@1</th><th>R@5</th><th>R@10</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>Paper</td>
      <td>92.2</td><td>96.4</td><td>97.0</td>
      <td>76.0</td><td>89.2</td><td>92.0</td>
      <td>95.1</td><td>98.5</td><td>99.1</td>
      <td>92.1</td><td>96.2</td><td>96.5</td>
    </tr>
    <tr>
      <td>Official Weights</td>
      <td>92.03</td><td>96.35</td><td>96.89</td>
      <td>76.49</td><td>89.35</td><td>91.99</td>
      <td>95.10</td><td>98.59</td><td>99.17</td>
      <td>92.09</td><td>96.05</td><td>96.54</td>
    </tr>
    <tr>
      <td>Ours</td>
      <td>91.62</td><td>96.22</td><td>96.49</td>
      <td>73.70</td><td>88.22</td><td>92.14</td>
      <td>94.88</td><td>98.51</td><td>99.21</td>
      <td>91.27</td><td>95.55</td><td>96.87</td>
    </tr>
  </tbody>
</table>


### Experiment Records

Training configuration and metrics are available in [reproduction/](reproduction/).

- [hparams.yaml](reproduction/hparams.yaml) — Training configuration.
- [metrics.csv](reproduction/metrics.csv) — Training and validation metrics.

## Reference

S. Izquierdo and J. Civera, "Optimal Transport Aggregation for Visual Place Recognition," CVPR 2024.

- [Paper](https://openaccess.thecvf.com/content/CVPR2024/html/Izquierdo_Optimal_Transport_Aggregation_for_Visual_Place_Recognition_CVPR_2024_paper.html)
- [Official Repository](https://github.com/serizba/salad)

The original implementation is licensed under GNU GPLv3, which is retained in this repository.


## Citation

This reproduction is based on the original SALAD paper and implementation. Please cite the original work:

```bibtex
@InProceedings{Izquierdo_CVPR_2024_SALAD,
  author    = {Izquierdo, Sergio and Civera, Javier},
  title     = {Optimal Transport Aggregation for Visual Place Recognition},
  booktitle = {Proceedings of the IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR)},
  year      = {2024}
}
```

- [Paper](https://openaccess.thecvf.com/content/CVPR2024/html/Izquierdo_Optimal_Transport_Aggregation_for_Visual_Place_Recognition_CVPR_2024_paper.html)
- [Official Repository](https://github.com/serizba/salad)

