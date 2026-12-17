# Official DINO SALAD evaluation, 322×322

- Source log: `logs/eval/official_dino_salad_322.log` (local-only)
- Log SHA-256: `f871f76949767d74b84926538ea6cb909160429bd940836e8812a408a03b6ec8`
- Checkpoint: `weights/dino_salad.ckpt`; SHA-256 `6b3f1720954293e83da6966c5cfcfc6713200d7fefadcca76fc51aeb80b3cada`
- Git commit: `1d91ee7da3440d362ead059e704a2e99de2a9b0b`
- Environment: A2GC; NVIDIA GeForce RTX 3090
- Command: `python3 eval.py --ckpt_path weights/dino_salad.ckpt --image_size 322 322 --batch_size 64 --val_datasets pitts250k_test MSLS Nordland SPED`
- Source label: `local_log`

| Dataset/split | R@1 | R@5 | R@10 |
| --- | ---: | ---: | ---: |
| Pitts250k-test | 95.10 | 98.59 | 99.17 |
| MSLS-val | 92.03 | 96.35 | 96.89 |
| Nordland | 76.49 | 89.35 | 91.99 |
| SPED | 92.09 | 96.05 | 96.54 |
