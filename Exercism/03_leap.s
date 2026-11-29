// x1: quotient
// x2: remainder
// x3: 4
// x4: 100
// x5: 400

.text
.globl leap_year

leap_year:
        // 1. divisible by 4? yes -> 2 / no -> no
        mov     x3, 4
        udiv    x1, x0, x3
        msub    x2, x1, x3, x0
        cmp     x2, 0
        b.ne    no

        // 2. divisible by 100? yes -> 2-2 / no -> yes
        mov     x4, 100
        udiv    x1, x0, x4
        msub    x2, x1, x4, x0
        cmp     x2, 0
        b.ne    yes

        // 2-2. divisible by 400? no -> no
        mov     x5, 400
        udiv    x1, x0, x5
        msub    x2, x1, x5, x0
        cmp     x2, 0
        b.ne    no
        b       yes

no:
        mov     x0, 0
        ret
yes:
        mov     x0, 1
        ret
