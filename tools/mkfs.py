#!/usr/bin/env python3
"""Create a blank CP/M-style disk image."""

from __future__ import annotations

import argparse
from pathlib import Path


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Create a blank CP/M disk image")
    parser.add_argument("output", type=Path, help="output disk image path")
    parser.add_argument("--tracks", type=int, default=77, help="number of tracks")
    parser.add_argument("--sectors", type=int, default=26, help="sectors per track")
    parser.add_argument("--sector-size", type=int, default=128, help="bytes per sector")
    parser.add_argument(
        "--fill",
        type=lambda value: int(value, 0),
        default=0xE5,
        help="byte value used to fill empty media",
    )
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    if args.tracks <= 0 or args.sectors <= 0 or args.sector_size <= 0:
        raise SystemExit("tracks, sectors, and sector size must be positive")
    if not 0 <= args.fill <= 0xFF:
        raise SystemExit("fill byte must be between 0 and 255")

    size = args.tracks * args.sectors * args.sector_size
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_bytes(bytes([args.fill]) * size)
    print(f"Wrote {args.output} ({size} bytes)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
