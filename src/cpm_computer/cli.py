"""Command-line entry points."""

from __future__ import annotations

import argparse

from .system import CpmComputer


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description="CP/M computer project utility")
    subcommands = parser.add_subparsers(dest="command")
    subcommands.add_parser("info", help="print the default machine configuration")
    return parser


def main(argv: list[str] | None = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    if args.command == "info":
        machine = CpmComputer()
        print(machine.config)
        return 0
    parser.print_help()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
