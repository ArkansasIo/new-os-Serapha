; CP/M BIOS disk tables.

BIOS_DPH0:  DW 0000H
            DW 0000H
            DW 0000H
            DW 0000H
            DW BIOS_DIRBUF
            DW BIOS_DPB0
            DW BIOS_CSV0
            DW BIOS_ALV0

BIOS_DPB0:  DW 26
            DB 3
            DB 7
            DB 0
            DW 242
            DW 63
            DB 0C0H
            DB 00H
            DW 16
            DW 2
