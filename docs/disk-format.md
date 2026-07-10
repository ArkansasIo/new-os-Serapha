# Disk Format

The default disk format matches a simple 8-inch CP/M-style layout:

- 77 tracks.
- 26 sectors per track.
- 128 bytes per sector.
- 2 reserved system tracks.
- Directory entries initialized with `E5h`.

The host model and `tools/mkfs.py` use this geometry by default. Change
`configs/default-machine.json`, `src/cpm_computer/config.py`, and the BIOS disk
parameter block together if you change the geometry.
