// w0: count

// w2: A counter
// w3: C counter
// w4: G counter
// w5: T counter

// w6: reading component

.text
.globl nucleotide_counts

nucleotide_counts:

        mov     w2, 0
        mov     w3, 0
        mov     w4, 0
        mov     w5, 0

loop:
        // 1. read from x1
        ldrb    w6, [x1], 1

        // 2. if reach 0, done
        cmp     w6, 0
        b.eq    done

        // 3. count dna
        cmp     w6, 'A'
        b.eq    count_a

        cmp     w6, 'C'
        b.eq    count_c

        cmp     w6, 'G'
        b.eq    count_g

        cmp     w6, 'T'
        b.eq    count_t

        // If the string contains characters that aren't A, C, G, or T
        // then it is invalid and you should signal an error.
        b       invalid

count_a:
        add     w2, w2, 1
        b       loop

count_c:
        add     w3, w3, 1
        b       loop

count_g:
        add     w4, w4, 1
        b       loop

count_t:
        add     w5, w5, 1
        b       loop

invalid:
        // all counters to -1 -> done
        mov     w2, -1
        mov     w3, -1
        mov     w4, -1
        mov     w5, -1
        b       done

done:
        strh    w2, [x0, 0]
        strh    w3, [x0, 2]
        strh    w4, [x0, 4]
        strh    w5, [x0, 6]
        ret
