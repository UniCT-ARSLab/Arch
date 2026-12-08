#!/usr/bin/env python
#
# asm.py
#

import sys
import string

from asm_encoder import *

def read_file(fname):
    f = open(fname)
    lines = map(lambda x:x[:-1], f.readlines())
    f.close()
    return list(lines)

def asm(fname, dname):
    lines = read_file(fname)
    program = [ ]
    cross_ref = { }
    try:
        pc = 0
        lineno = 0
        for l in lines:
            lineno += 1
            if len(l) == 0:
                continue
            if (l[0] == ' ')or(l[0] == '\t'):
                #no label
                opcode = encode(l.strip())
                program.append( (opcode, l) )
                pc += 1
            else:
                fields = l.strip().upper().split()
                label = fields[0]
                cross_ref[label] = pc
                if len(fields) > 1:
                    opcode = encode(" ".join(fields[1:]))
                    program.append( (opcode, l) )
                    pc += 1


        for pc in range(0, len(program)):
            (instr, l) = program[pc]
            if type(instr) == tuple:
                label = instr[1]
                target = cross_ref[label]
                mask = instr[3]
                if instr[2] == 'r':
                    value = target - (pc)
                elif instr[2] == 'a':
                    value = target
                opcode = instr[0] | (value & mask)
                program[pc] = (opcode, l)
    except AsmError as e:
        print(e.message, " in line ", lineno)
        sys.exit(1)
    pc = 0
    df = open(dname, "w")
    df.write("v3.0 hex words addressed")
    for (c,l) in program:
        if (pc % 16) == 0:
            df.write("\n%04x: " % (pc))
        print( "%4d : %s\t%s" % (pc , ("0000" + (hex(c).lstrip("0x")))[-4:], l ) )
        df.write("%04x " % (c))
        pc += 1
    df.write("\n")
    df.close()


if __name__ == "__main__":
    asm(sys.argv[1], sys.argv[2])

