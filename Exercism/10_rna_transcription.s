// w2: dna
// w3: rna

.text
.globl to_rna

to_rna:

loop:
        // 1. read from x1
        ldrb    w2, [x1], 1

        // 2. if reach 0, done
        cmp     w2, 0
        b.eq    done

        // 3. dna to rna
        cmp     w2, 'A'          // A -> U
        b.eq    a_to_u

        cmp     w2, 'C'          // C -> G
        b.eq    c_to_g

        cmp     w2, 'G'          // G -> C
        b.eq    g_to_c

        cmp     w2, 'T'          // T -> A
        b.eq    t_to_a

        b       loop

g_to_c:
        mov     w3, 'C'
        strb    w3, [x0], 1
        b       loop

c_to_g:
        mov     w3, 'G'
        strb    w3, [x0], 1
        b       loop

t_to_a:
        mov     w3, 'A'
        strb    w3, [x0], 1
        b       loop

a_to_u:
        mov     w3, 'U'
        strb    w3, [x0], 1
        b       loop

done:
        strb    wzr, [x0]
        ret
