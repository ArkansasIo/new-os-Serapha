"""Simple byte-buffered UART device."""

from __future__ import annotations

from collections import deque
from dataclasses import dataclass, field

from ..config import SerialConfig
from ..types import Byte, Port, byte
from .base import Device


@dataclass
class UartDevice(Device):
    config: SerialConfig = field(default_factory=SerialConfig)
    rx: deque[int] = field(default_factory=deque)
    tx: deque[int] = field(default_factory=deque)

    def __init__(self, config: SerialConfig | None = None) -> None:
        super().__init__("uart")
        self.config = config or SerialConfig()
        self.rx = deque()
        self.tx = deque()

    def input(self, port: Port | int) -> Byte:
        port_int = int(port) & 0xFF
        if port_int == self.config.status_port:
            status = self.config.tx_ready_mask
            if self.rx:
                status |= self.config.rx_ready_mask
            return byte(status)
        if port_int == self.config.data_port and self.rx:
            return byte(self.rx.popleft())
        return byte(0)

    def output(self, port: Port | int, value: Byte | int) -> None:
        if (int(port) & 0xFF) == self.config.data_port:
            self.tx.append(int(value) & 0xFF)

    def receive_text(self, text: str) -> None:
        self.rx.extend(text.encode("ascii", errors="replace"))

    def transmitted_text(self) -> str:
        data = bytes(self.tx)
        self.tx.clear()
        return data.decode("ascii", errors="replace")
