.text
.globl square_of_sum
.globl sum_of_squares
.globl difference_of_squares


// ***** square_of_sum *****

// x0: n
// x1: natural numbers
// x2: sum

square_of_sum:
        // 1. get sum
        mov        x1, 1                // initialize x1
        mov        x2, 0                // initialize x2
loop1:
        cmp        x1, x0               // until x1 get x0
        b.gt       square

        add        x2, x2, x1           // sum + natural numbers
        add        x1, x1, 1            // x1 + 1
        b          loop1

        // 2. get square
square:
        mul        x0, x2, x2
done1:
        ret


// ***** sum_of_squares *****

// x0: n
// x1: natural numbers
// x2: squares
// x3: sum

sum_of_squares:
        // 1. get squares
        mov        x1, 1                // initialize x1
        mov        x3, 0                // initialize x3
        
loop2:
        cmp        x1, x0               // until x1 get x0
        b.gt       done2

        mul        x2, x1, x1
        
        // 2. put in sum
        add        x3, x3, x2

        add        x1, x1, 1
        b          loop2

done2:
        mov        x0, x3
        ret


// ***** difference_of_squares *****

// x0: n
// x1: natural numbers
// x2: square of sum
// x3: sum of squares
// x4: sum
// x5: squares

difference_of_squares:
        mov        x1, 1
        mov        x2, 0
        mov        x3, 0
        mov        x4, 0

loop3:
        cmp        x1, x0
        b.gt       done3
        
        // 1. get square of sum
        add        x4, x4, x1
        mul        x2, x4, x4

        // 2. get sum of squares
        mul        x5, x1, x1
        add        x3, x3, x5

        add        x1, x1, 1
        b          loop3

done3:
        sub        x0, x2, x3
        ret
