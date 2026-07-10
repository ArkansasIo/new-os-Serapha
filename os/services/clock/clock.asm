; CPMX clock service.
; CP/M machines may not have a hardware RTC, so this stores software fields.

CLOCK_HOUR:     DB 00H
CLOCK_MINUTE:   DB 00H
CLOCK_SECOND:   DB 00H
CLOCK_TICKS:    DW 0000H

CLOCK_INIT:
            XRA A
            STA CLOCK_HOUR
            STA CLOCK_MINUTE
            STA CLOCK_SECOND
            SHLD CLOCK_TICKS
            RET

CLOCK_TICK:
            LHLD CLOCK_TICKS
            INX H
            SHLD CLOCK_TICKS
            RET

CLOCK_GET:
            LXI H,CLOCK_HOUR
            XRA A
            RET

CLOCK_SET:
            ; H = hour, L = minute, A = second
            MOV B,A
            MOV A,H
            STA CLOCK_HOUR
            MOV A,L
            STA CLOCK_MINUTE
            MOV A,B
            STA CLOCK_SECOND
            XRA A
            RET
