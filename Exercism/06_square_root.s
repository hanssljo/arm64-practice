// 1	        | 1
// 25           | 5
// 196	        | 14
// 4905601600	| 70040

// x1: i
// x2: i^2

.text
.globl square_root

square_root:
        // 1. get number that has int square root
        mov        x1, 1

loop:
        mul        x2, x1, x1
        
        // 2. scan x0 from 1
        cmp        x0, x2
        b.ne       next
        
        // 3. if matches x2 -> x1 = x0
        mov        x0, x1
        ret

        // 4. if not matches -> continue
next:
        add        x1, x1, 1
        b          loop
