#!/usr/bin/env python3
"""Extract a Lightning checkpoint's state_dict into a standalone file.

Only run this on a checkpoint you trust: torch.load uses Python pickle data.
"""

from __future__ import annotations

import argparse
from collections.abc import Mapping
from pathlib import Path

import torch


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--src", type=Path, required=True, help="Lightning checkpoint")
    parser.add_argument("--dst", type=Path, required=True, help="Output state-dict file")
    parser.add_argument(
        "--overwrite",
        action="store_true",
        help="Replace an existing destination (otherwise extraction refuses to overwrite)",
    )
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    source = args.src.expanduser().resolve()
    destination = args.dst.expanduser().resolve()

    if source == destination:
        raise SystemExit("Source and destination must be different files.")
    if not source.is_file():
        raise SystemExit(f"Checkpoint not found: {source}")
    if destination.exists() and not args.overwrite:
        raise SystemExit(
            f"Destination already exists: {destination} (pass --overwrite explicitly to replace it)"
        )

    # Lightning checkpoint files are pickle containers. Load only trusted files.
    checkpoint = torch.load(source, map_location="cpu", weights_only=False)
    if not isinstance(checkpoint, Mapping) or "state_dict" not in checkpoint:
        raise SystemExit(f"No state_dict mapping found in checkpoint: {source}")

    state_dict = checkpoint["state_dict"]
    if not isinstance(state_dict, Mapping):
        raise SystemExit("checkpoint['state_dict'] is not a mapping")

    destination.parent.mkdir(parents=True, exist_ok=True)
    save_mode = "wb" if args.overwrite else "xb"
    with destination.open(save_mode) as output_file:
        torch.save(dict(state_dict), output_file)

    print(f"Saved {len(state_dict)} state-dict entries to {destination}")


if __name__ == "__main__":
    main()
