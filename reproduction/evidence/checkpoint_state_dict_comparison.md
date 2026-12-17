# Checkpoint state-dict comparison

Source: `logs/eval/checkpoint_state_dict_comparison.log` (local-only).
SHA-256: `dc8657425d5c221eb46314dfdcaa73cb2af02cad7601e37092f5f0d5bb06f954`.

Compared each extracted `weights/my_salad_epXX.ckpt` with the corresponding
Lightning checkpoint in `logs/lightning_logs/version_0/checkpoints/` after
loading on CPU. Both epoch pairs contained 188 keys each; keys were identical,
and all corresponding tensors matched in shape, dtype, and value.

| Extracted file | Lightning checkpoint | Keys | Tensor mismatches | Identical |
| --- | --- | ---: | ---: | --- |
| `weights/my_salad_ep01.ckpt` | `dinov2_vitb14_(01)_R1[0.9470]_R5[0.9915].ckpt` | 188 | 0 | Yes |
| `weights/my_salad_ep03.ckpt` | `dinov2_vitb14_(03)_R1[0.9470]_R5[0.9901].ckpt` | 188 | 0 | Yes |

This confirms identical state-dict contents for these pairs. It does not
independently prove the historical extraction command or timestamp.
