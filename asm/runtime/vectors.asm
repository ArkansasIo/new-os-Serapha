; Reset and interrupt vector placeholders.

            ORG 0000H
RST0_VEC:   JMP RESET

            ORG 0008H
RST1_VEC:   RET

            ORG 0010H
RST2_VEC:   RET

            ORG 0018H
RST3_VEC:   RET

            ORG 0020H
RST4_VEC:   RET

            ORG 0028H
RST5_VEC:   RET

            ORG 0030H
RST6_VEC:   RET

            ORG 0038H
RST7_VEC:   RET
