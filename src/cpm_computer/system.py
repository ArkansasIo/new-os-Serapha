"""Top-level CP/M computer composition."""

from __future__ import annotations

from dataclasses import dataclass, field

from .bus import Bus
from .config import MachineConfig
from .cpu import Intel8080
from .devices import DiskController, UartDevice
from .memory import BankedRomMemory


@dataclass
class CpmComputer:
    config: MachineConfig = field(default_factory=MachineConfig)
    rom: bytes = b""
    memory: BankedRomMemory = field(init=False)
    bus: Bus = field(init=False)
    cpu: Intel8080 = field(init=False)
    uart: UartDevice = field(init=False)
    disk: DiskController = field(init=False)

    def __post_init__(self) -> None:
        self.memory = BankedRomMemory(
            size=self.config.memory.ram_size,
            rom_base=self.config.memory.rom_base,
            rom=self.rom,
        )
        self.bus = Bus(self.memory)
        self.cpu = Intel8080(self.bus)
        self.uart = UartDevice(self.config.serial)
        self.disk = DiskController(self.memory, self.config.disk)
        self._attach_devices()

    def _attach_devices(self) -> None:
        serial = self.config.serial
        disk = self.config.disk
        self.bus.attach(serial.data_port, self.uart)
        self.bus.attach(serial.status_port, self.uart)
        self.bus.attach(disk.command_port, self.disk)
        self.bus.attach(disk.track_port, self.disk)
        self.bus.attach(disk.sector_port, self.disk)
        self.bus.attach(disk.dma_low_port, self.disk)
        self.bus.attach(disk.dma_high_port, self.disk)
        self.bus.attach(disk.status_port, self.disk)

    def reset(self) -> None:
        self.cpu.reset()

    def run_until_halt(self, max_steps: int = 10_000) -> int:
        steps = 0
        while not self.cpu.halted and steps < max_steps:
            self.cpu.step()
            steps += 1
        return steps
