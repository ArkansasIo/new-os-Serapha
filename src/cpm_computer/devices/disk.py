"""CP/M-style 128-byte sector disk controller."""

from __future__ import annotations

from dataclasses import dataclass, field

from ..config import DiskConfig
from ..memory import Memory
from ..types import Byte, DiskCommand, Port, byte
from .base import Device


@dataclass
class DiskImage:
    config: DiskConfig
    data: bytearray = field(init=False)

    def __post_init__(self) -> None:
        size = self.config.tracks * self.config.sectors_per_track * self.config.sector_size
        self.data = bytearray([0xE5] * size)

    def offset(self, track: int, sector: int) -> int:
        if not 0 <= track < self.config.tracks:
            raise ValueError("track out of range")
        if not 1 <= sector <= self.config.sectors_per_track:
            raise ValueError("sector out of range")
        return ((track * self.config.sectors_per_track) + (sector - 1)) * self.config.sector_size

    def read_sector(self, track: int, sector: int) -> bytes:
        start = self.offset(track, sector)
        end = start + self.config.sector_size
        return bytes(self.data[start:end])

    def write_sector(self, track: int, sector: int, payload: bytes) -> None:
        if len(payload) != self.config.sector_size:
            raise ValueError("sector payload has incorrect size")
        start = self.offset(track, sector)
        self.data[start : start + self.config.sector_size] = payload


@dataclass
class DiskController(Device):
    memory: Memory
    config: DiskConfig = field(default_factory=DiskConfig)
    image: DiskImage = field(init=False)
    track: int = 0
    sector: int = 1
    dma: int = 0x0080
    status: int = 0

    def __init__(self, memory: Memory, config: DiskConfig | None = None) -> None:
        super().__init__("disk")
        self.memory = memory
        self.config = config or DiskConfig()
        self.image = DiskImage(self.config)
        self.track = 0
        self.sector = 1
        self.dma = 0x0080
        self.status = 0

    def input(self, port: Port | int) -> Byte:
        if (int(port) & 0xFF) == self.config.status_port:
            return byte(self.status)
        return byte(0xFF)

    def output(self, port: Port | int, value: Byte | int) -> None:
        port_int = int(port) & 0xFF
        value_int = int(value) & 0xFF
        if port_int == self.config.track_port:
            self.track = value_int
        elif port_int == self.config.sector_port:
            self.sector = value_int
        elif port_int == self.config.dma_low_port:
            self.dma = (self.dma & 0xFF00) | value_int
        elif port_int == self.config.dma_high_port:
            self.dma = (value_int << 8) | (self.dma & 0x00FF)
        elif port_int == self.config.command_port:
            self._run_command(DiskCommand(value_int))

    def _run_command(self, command: DiskCommand) -> None:
        try:
            if command == DiskCommand.READ:
                payload = self.image.read_sector(self.track, self.sector)
                self.memory.load(self.dma, payload)
            elif command == DiskCommand.WRITE:
                payload = self.memory.slice(self.dma, self.config.sector_size)
                self.image.write_sector(self.track, self.sector, payload)
            self.status = 0
        except ValueError:
            self.status = 1
