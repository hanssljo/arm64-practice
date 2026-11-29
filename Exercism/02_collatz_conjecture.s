.equ INVALID_NUMBER, -1

// x1: 2
// x2: quotient
// x3: remainder
// x4: 3
// x5: counter

.text
.globl steps

steps:
        cmp     x0, 0
        b.le    invalid

        mov     x5, 0

test:
        // 1. if 1 -> done
        cmp     x0, 1
        b.eq    done

        // 2. get remainder
        mov     x1, 2
        udiv    x2, x0, x1
        msub    x3, x1, x2, x0

        // 3. if even or odd
        cmp     x3, 0
        b.ne    odd

        // 4. if even -> divide it by 2
        udiv    x0, x0, x1
        add     x5, x5, 1
        b       test

        // 5. if odd -> multiply it by 3 and add 1
odd:
        mov     x4, 3
        mul     x0, x0, x4
        add     x0, x0, 1
        add     x5, x5, 1
        b       test

invalid:
        mov x0, INVALID_NUMBER
        ret

done:
        mov     x0, x5
        ret
