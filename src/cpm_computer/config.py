"""Machine configuration structures."""

from __future__ import annotations

from dataclasses import dataclass, field

from .types import CpuKind


@dataclass(frozen=True)
class SerialConfig:
    data_port: int = 0x00
    status_port: int = 0x01
    rx_ready_mask: int = 0x01
    tx_ready_mask: int = 0x02


@dataclass(frozen=True)
class DiskConfig:
    command_port: int = 0x10
    track_port: int = 0x11
    sector_port: int = 0x12
    dma_low_port: int = 0x13
    dma_high_port: int = 0x14
    status_port: int = 0x15
    tracks: int = 77
    sectors_per_track: int = 26
    sector_size: int = 128
    reserved_tracks: int = 2


@dataclass(frozen=True)
class MemoryConfig:
    ram_size: int = 0x10000
    rom_base: int = 0x0000
    rom_size: int = 0x2000
    rom_disable_port: int = 0x1F


@dataclass(frozen=True)
class MachineConfig:
    name: str = "cpm-64k"
    cpu: CpuKind = CpuKind.ZILOG_Z80
    clock_hz: int = 4_000_000
    memory: MemoryConfig = field(default_factory=MemoryConfig)
    serial: SerialConfig = field(default_factory=SerialConfig)
    disk: DiskConfig = field(default_factory=DiskConfig)
