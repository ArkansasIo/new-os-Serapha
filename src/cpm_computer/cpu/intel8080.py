"""Small Intel 8080 execution shell.

This is a stepping point for the emulator. It models registers, reset state,
and instruction fetch, but it intentionally does not claim to be a full CPU yet.
"""

from __future__ import annotations

from dataclasses import dataclass, field

from ..bus import Bus
from ..types import Word, word


@dataclass
class Registers8080:
    a: int = 0
    b: int = 0
    c: int = 0
    d: int = 0
    e: int = 0
    h: int = 0
    l: int = 0
    sp: int = 0xFFFF
    pc: int = 0x0000
    flags: int = 0x02


@dataclass
class Intel8080:
    bus: Bus
    registers: Registers8080 = field(default_factory=Registers8080)
    halted: bool = False

    def reset(self) -> None:
        self.registers = Registers8080()
        self.halted = False

    def fetch_byte(self) -> int:
        pc = self.registers.pc
        value = int(self.bus.read_memory(pc))
        self.registers.pc = int(word(pc + 1))
        return value

    def step(self) -> int:
        opcode = self.fetch_byte()
        if opcode == 0x00:  # NOP
            return 4
        if opcode == 0x76:  # HLT
            self.halted = True
            return 7
        raise NotImplementedError(f"opcode 0x{opcode:02X} is not implemented")

    @property
    def pc(self) -> Word:
        return word(self.registers.pc)
