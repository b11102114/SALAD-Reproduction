# Local SALAD epoch-3 evaluation, 322×322

- Source log: `logs/eval/my_salad_ep03_322.log` (local-only)
- Log SHA-256: `f32a03a48a07b13252281b150268adce303cf935ecedb29364ecc71ff6736a48`
- Checkpoint: `weights/my_salad_ep03.ckpt`; SHA-256 `349e6cbd113391a04bb09c36320ce8a65af35d37ff9f7079b734fa2893397193`
- Checkpoint provenance: state dict exactly matches the epoch-3 Lightning checkpoint; see [comparison](checkpoint_state_dict_comparison.md)
- Git commit: `1d91ee7da3440d362ead059e704a2e99de2a9b0b`
- Environment: A2GC; NVIDIA GeForce RTX 3090
- Command: `python3 eval.py --ckpt_path weights/my_salad_ep03.ckpt --image_size 322 322 --batch_size 64 --val_datasets pitts250k_test MSLS Nordland SPED`
- Source label: `local_log`

| Dataset/split | R@1 | R@5 | R@10 |
| --- | ---: | ---: | ---: |
| Pitts250k-test | 94.88 | 98.51 | 99.21 |
| MSLS-val | 91.62 | 96.22 | 96.49 |
| Nordland | 73.70 | 88.22 | 92.14 |
| SPED | 91.27 | 95.55 | 96.87 |
