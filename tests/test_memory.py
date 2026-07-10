from cpm_computer.memory import BankedRomMemory, Memory


def test_memory_read_write_wraps_bytes() -> None:
    memory = Memory()
    memory.write(0x1000, 0x1FF)
    assert int(memory.read(0x1000)) == 0xFF


def test_banked_rom_reads_rom_until_disabled() -> None:
    memory = BankedRomMemory(rom=b"\x3E\x41")
    memory.write(0x0000, 0x00)
    assert int(memory.read(0x0000)) == 0x3E
    memory.disable_rom()
    assert int(memory.read(0x0000)) == 0x00
