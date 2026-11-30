// x1: quotient
// x2: remainder
// x3: sum

// x4: 2

.text
.globl egg_count

egg_count:
        mov     x3, 0
        mov     x4, 2

        // 1. while quotient becomes 0
loop:
        cmp     x0, 0
        b.eq    done

        // 2. n/2 and get remainder
        udiv    x1, x0, x4
        msub    x2, x1, x4, x0
        add     x3, x3, x2

        mov     x0, x1
        b       loop

done:
        mov     x0, x3
        ret
