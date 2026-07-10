from cpm_computer.devices import DiskController, UartDevice
from cpm_computer.memory import Memory


def test_uart_receive_and_transmit() -> None:
    uart = UartDevice()
    uart.receive_text("A")
    assert int(uart.input(0x01)) & 0x01
    assert int(uart.input(0x00)) == ord("A")
    uart.output(0x00, ord("B"))
    assert uart.transmitted_text() == "B"


def test_disk_read_writes_sector_to_memory() -> None:
    memory = Memory()
    disk = DiskController(memory)
    disk.image.write_sector(0, 1, bytes([0xAA]) * 128)
    disk.output(0x13, 0x80)
    disk.output(0x14, 0x00)
    disk.output(0x10, 0x01)
    assert memory.slice(0x0080, 4) == b"\xAA\xAA\xAA\xAA"
