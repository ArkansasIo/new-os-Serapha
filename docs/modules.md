# Module Structure

## Package Tree

```text
src/cpm_computer/
  config.py              machine, memory, serial, and disk configuration types
  types.py               byte, word, address, port, and enum types
  memory.py              RAM and ROM overlay structures
  bus.py                 memory and I/O routing
  system.py              complete machine composition
  cli.py                 command-line entry point
  cpu/
    intel8080.py         CPU register and stepping shell
  devices/
    base.py              device base class
    uart.py              serial console subclass
    disk.py              disk image and controller subclasses
```

## Subsystems

- CPU subsystem: `cpu/`
- Device subsystem: `devices/`
- Configuration subsystem: `config.py` and `configs/`
- Hardware subsystem: `hardware/`
- Firmware subsystem: `firmware/`
- CP/M operating-system subsystem: `cpm/`
- Host tools subsystem: `tools/`
