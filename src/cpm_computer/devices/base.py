"""Base device classes."""

from __future__ import annotations

from dataclasses import dataclass

from ..types import Byte, Port, byte


@dataclass
class Device:
    name: str

    def input(self, port: Port | int) -> Byte:
        return byte(0xFF)

    def output(self, port: Port | int, value: Byte | int) -> None:
        return None
