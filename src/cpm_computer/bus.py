"""Address and I/O bus coordination."""

from __future__ import annotations

from dataclasses import dataclass, field
from typing import Protocol

from .memory import Memory
from .types import Address, Byte, Port, byte


class IoDevice(Protocol):
    def input(self, port: Port | int) -> Byte:
        ...

    def output(self, port: Port | int, value: Byte | int) -> None:
        ...


@dataclass
class Bus:
    memory: Memory
    devices: dict[int, IoDevice] = field(default_factory=dict)

    def attach(self, port: int, device: IoDevice) -> None:
        self.devices[port & 0xFF] = device

    def read_memory(self, addr: Address | int) -> Byte:
        return self.memory.read(addr)

    def write_memory(self, addr: Address | int, value: Byte | int) -> None:
        self.memory.write(addr, value)

    def input(self, port: Port | int) -> Byte:
        device = self.devices.get(int(port) & 0xFF)
        if device is None:
            return byte(0xFF)
        return device.input(port)

    def output(self, port: Port | int, value: Byte | int) -> None:
        device = self.devices.get(int(port) & 0xFF)
        if device is not None:
            device.output(port, value)
