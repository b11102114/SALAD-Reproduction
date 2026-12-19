# SALAD project guidance

## Goal and directories

Maintain an auditable reproduction of the SALAD research project while preserving upstream code, history, and the GPLv3 license. Source code is in the repository root and `dataloaders/`, `models/`, and `utils/`; `datasets/` contains evaluation indexes/ground truth; `reproduction/` contains procedures, results, and reviewed evidence snapshots. `logs/` and `weights/` are local experiment outputs and are not routinely versioned.

## Before running work

- Confirm the active environment, required dataset/image roots, current branch, Git status, and remotes.
- A failed query inside the sandbox does not prove that a host resource is absent.
- For Conda environments, datasets, or GPU resources outside the project workspace, first diagnose sandbox, permission, shell, PATH, and host-context differences.
- When needed, request the minimum additional permission required for read-only inspection and complete the query rather than delegating it to the user.
- Do not record a resource as absent or present unless that state was verified in the relevant host context; distinguish inaccessible/unknown from absent.
- Do not modify, move, delete, or overwrite original data, logs, checkpoints, or experiment outputs. Preserve existing user changes.
- Do not launch long training or evaluation jobs, delete data, or force-push without explicit authorization.

## Experiment records

- Record the actual command and parameters, environment, dataset/split, seed (if recorded), checkpoint, Git commit, and evaluation results for each experiment. Leave unrecorded fields blank; do not infer them.
- Every reported value must identify its evidence source. Use `local_log`, `official_readme`, or `unknown`; unknown information must not be guessed.
- Use the `paper` source label for claims transcribed from a cited paper/table, keeping these separate from local reproduction results.
- Preserve original logs and outputs. Add only security-reviewed, appropriately small evidence snapshots when needed, with source paths and provenance.
- After an experiment, update `reproduction/README.md` and `reproduction/experiments.csv` so claims and evidence remain traceable.

## Completion report

Report the outcome, modified files, unresolved issues, and next steps concisely.
