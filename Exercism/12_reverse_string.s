// x1: first position
// w2: first char
// x3: last position
// w4: last char

.text
.globl reverse

reverse:

        // get first and the last position
        mov     x1, x0          // first position

find_last:
        ldrb    w4, [x0], 1
        cmp     w4, 0
        b.ne    find_last

        sub     x3, x0, 2       // last position

loop:
        cmp     x1, x3 
        b.ge    done

        ldrb    w2, [x1]        // first char
        ldrb    w4, [x3]        // last char

        // reverse chars
        strb    w2, [x3]
        strb    w4, [x1]

        // see next
        add     x1, x1, 1
        sub     x3, x3, 1
        
        b       loop

done:
        ret
