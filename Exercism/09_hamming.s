// x2: reading x0
// x3: reading x1

// x4: hamming distance

.equ UNEQUAL_LENGTHS, -1

.text
.globl distance

distance:

        mov     x4, 0

loop:
        ldrb    w2, [x0], 1
        ldrb    w3, [x1], 1

        cmp     x2, 0
        b.eq    to_be_done
        cmp     x3, 0
        b.eq    invalid

        cmp     x2, x3
        b.ne    add_hamming
        b       loop

add_hamming:
        add     x4, x4, 1
        b       loop

to_be_done:
        cmp     x3, 0
        b.ne    invalid
        b       done

invalid:
        mov     x0, UNEQUAL_LENGTHS
        ret
        
done:
        mov     x0, x4
        ret
