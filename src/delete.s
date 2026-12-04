// x0=array, x1=length, x2=value -> x0=new length/-1 missing.
.text
.global delete
.type delete, %function
delete:
       stp x29, x30, [sp, #-48]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]

    mov x19, x0
    mov x20, x1
    mov x21, x2

    // Find the value
    bl find_position
    mov x22, x0

    // Check if the value exists
    cmp x22, x20
    b.hs delete_missing

    lsl x3, x22, #3
    add x3, x19, x3
    ldur x4, [x3, #0]
    cmp x4, x21
    b.ne delete_missing

    // Close the gap
    mov x0, x19
    add x1, x22, #1
    mov x2, x20
    bl shift_left

    sub x0, x20, #1
    b delete_done

delete_missing:
    mov x0, #-1

delete_done:
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret
.size delete, .-delete
.section .note.GNU-stack,"",@progbits
