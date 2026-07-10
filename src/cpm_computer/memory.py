"""RAM and ROM-backed address-space helpers."""

from __future__ import annotations

from dataclasses import dataclass, field

from .types import ADDRESS_SPACE_SIZE, Address, Byte, address, byte


@dataclass
class Memory:
    size: int = ADDRESS_SPACE_SIZE
    _data: bytearray = field(init=False, repr=False)

    def __post_init__(self) -> None:
        if self.size <= 0 or self.size > ADDRESS_SPACE_SIZE:
            raise ValueError("memory size must be between 1 and 65536 bytes")
        self._data = bytearray(self.size)

    def read(self, addr: Address | int) -> Byte:
        return byte(self._data[int(addr) % self.size])

    def write(self, addr: Address | int, value: Byte | int) -> None:
        self._data[int(addr) % self.size] = int(value) & 0xFF

    def load(self, start: Address | int, payload: bytes) -> None:
        start_int = int(address(int(start)))
        end = start_int + len(payload)
        if end > self.size:
            raise ValueError("payload does not fit in memory")
        self._data[start_int:end] = payload

    def slice(self, start: Address | int, length: int) -> bytes:
        start_int = int(address(int(start)))
        end = start_int + length
        if length < 0 or end > self.size:
            raise ValueError("invalid memory slice")
        return bytes(self._data[start_int:end])


@dataclass
class BankedRomMemory(Memory):
    rom_base: int = 0x0000
    rom: bytes = b""
    rom_enabled: bool = True

    def read(self, addr: Address | int) -> Byte:
        addr_int = int(address(int(addr)))
        offset = addr_int - self.rom_base
        if self.rom_enabled and 0 <= offset < len(self.rom):
            return byte(self.rom[offset])
        return super().read(addr_int)

    def disable_rom(self) -> None:
        self.rom_enabled = False
