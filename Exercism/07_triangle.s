// w0: first side of triangle
// w1: second side of triangle
// w2: third side of triangle

// w3: the sum of the lengths of any two sides

.text
.globl equilateral
.globl isosceles
.globl scalene


// ***** equilateral *****
// all three sides the same length

equilateral:

// 1. triangle?
        // 1-1. all sides have to be of length > 0
        cmp     w0, 0
        b.le    no
        cmp     w1, 0
        b.le    no
        cmp     w2, 0
        b.le    no

        // 1-2. w1 + w2 ≥ w3 / w2 + w3 ≥ w1 / w1 + w3 ≥ w2
        // the sum of the lengths of any two sides must be greater than or equal to the length of the third side
        // 1-2-1. w1 + w2 ≥ w3
        add     w3, w0, w1
        cmp     w3, w2
        b.le    no
        // 1-2-2. w2 + w3 ≥ w1
        add     w3, w1, w2
        cmp     w3, w0
        b.le    no
        // 1-2-3. w1 + w3 ≥ w2
        add     w3, w0, w2
        cmp     w3, w1
        b.le    no

// 2. equilateral?
        cmp     w0, w1
        b.ne    no
        cmp     w1, w2
        b.ne    no
        
        b       yes


// ***** isosceles *****
// at least two sides the same length

isosceles:

// 1. triangle?
        // 1-1. all sides have to be of length > 0
        cmp     w0, 0
        b.le    no
        cmp     w1, 0
        b.le    no
        cmp     w2, 0
        b.le    no

        // 1-2. w1 + w2 ≥ w3 / w2 + w3 ≥ w1 / w1 + w3 ≥ w2
        // the sum of the lengths of any two sides must be greater than or equal to the length of the third side
        // 1-2-1. w1 + w2 ≥ w3
        add     w3, w0, w1
        cmp     w3, w2
        b.le    no
        // 1-2-2. w2 + w3 ≥ w1
        add     w3, w1, w2
        cmp     w3, w0
        b.le    no
        // 1-2-3. w1 + w3 ≥ w2
        add     w3, w0, w2
        cmp     w3, w1
        b.le    no

// 2. isosceles?
        cmp     w0, w1
        b.eq    yes
        cmp     w1, w2
        b.eq    yes
        cmp     w0, w2
        b.eq    yes

        b       no


// ***** scalene *****
// all sides of different lengths

scalene:

// 1. triangle?
        // 1-1. all sides have to be of length > 0
        cmp     w0, 0
        b.le    no
        cmp     w1, 0
        b.le    no
        cmp     w2, 0
        b.le    no

        // 1-2. w1 + w2 ≥ w3 / w2 + w3 ≥ w1 / w1 + w3 ≥ w2
        // the sum of the lengths of any two sides must be greater than or equal to the length of the third side
        // 1-2-1. w1 + w2 ≥ w3
        add     w3, w0, w1
        cmp     w3, w2
        b.le    no
        // 1-2-2. w2 + w3 ≥ w1
        add     w3, w1, w2
        cmp     w3, w0
        b.le    no
        // 1-2-3. w1 + w3 ≥ w2
        add     w3, w0, w2
        cmp     w3, w1
        b.le    no

// 2. scalene
        cmp     w0, w1
        b.eq    no
        cmp     w1, w2
        b.eq    no
        cmp     w0, w2
        b.eq    no

        b       yes

// ===== helper =====
// yes -> 1
yes:
        mov     w0, 1
        ret

// no -> 0
no:
        mov     x0, 0
        ret
