"""Shared value types and machine constants."""

from __future__ import annotations

from enum import Enum
from typing import NewType

Byte = NewType("Byte", int)
Word = NewType("Word", int)
Address = NewType("Address", int)
Port = NewType("Port", int)

ADDRESS_SPACE_SIZE = 0x10000
BYTE_MASK = 0xFF
WORD_MASK = 0xFFFF


class CpuKind(str, Enum):
    INTEL_8080 = "intel-8080"
    ZILOG_Z80 = "zilog-z80"


class ResetMode(str, Enum):
    COLD = "cold"
    WARM = "warm"


class DiskCommand(int, Enum):
    NONE = 0x00
    READ = 0x01
    WRITE = 0x02


def byte(value: int) -> Byte:
    return Byte(value & BYTE_MASK)


def word(value: int) -> Word:
    return Word(value & WORD_MASK)


def address(value: int) -> Address:
    return Address(value & WORD_MASK)


def port(value: int) -> Port:
    return Port(value & BYTE_MASK)
