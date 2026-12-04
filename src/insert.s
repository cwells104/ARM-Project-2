// x0=array, x1=length, x2=capacity, x3=value -> x0=new length/-1 duplicate/-2 full.
.text
.global insert
.type insert, %function
insert:
        stp x29, x30, [sp, #-64]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    str x23, [sp, #48]

    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, x3

    // Find insertion position
    mov x2, x22
    bl find_position
    mov x23, x0

    // Check for duplicate
    cmp x23, x20
    b.hs check_capacity

    lsl x4, x23, #3
    add x4, x19, x4
    ldur x5, [x4, #0]
    cmp x5, x22
    b.eq insert_duplicate

check_capacity:
    cmp x20, x21
    b.hs insert_full

    // Open space for new value
    mov x0, x19
    mov x1, x23
    mov x2, x20
    bl shift_right

    // Store new value
    lsl x4, x23, #3
    add x4, x19, x4
    stur x22, [x4, #0]

    add x0, x20, #1
    b insert_done

insert_duplicate:
    mov x0, #-1
    b insert_done

insert_full:
    mov x0, #-2

insert_done:
    ldr x23, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #64
    ret
.size insert, .-insert
.section .note.GNU-stack,"",@progbits
