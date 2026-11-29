// 1  |  1(2^0)
// 2  |  2(2^1)
// 3  |  4(2^2)
// 4  |  8(2^3)

.text
.globl square
.globl total

// ***** square part *****

// x1: n-1

square:
        // 1. test valid square
        cmp     x0, 1
        b.lt    invalid
        cmp     x0, 64
        b.gt    invalid

        // 2. test yes -> 2^(n-1)
        sub     x1, x0, 1               // make n-1
        mov     x0, 1                   // initialize x0 to 1
        lsl     x0, x0, x1
        ret

        // 3. test no -> return 0
invalid:
        mov     x0, 0
        ret


// ***** total part *****

// x1: n
// x2: 2^n

total:
        // initialize
        mov     x0, 0                   // x0: sum
        mov     x1, 0                   // x1: n = 0
        mov     x2, 1                   // x2: 2^0
        
loop:
        // 1. add to x0
        add     x0, x0, x2
        // 2. make 2^n
        lsl     x2, x2, 1
        // 3. n+1
        add     x1, x1, 1
        
        // if n reaches 64 -> done
        cmp     x1, 64
        b.lt    loop

done:
        ret
