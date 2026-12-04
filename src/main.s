// Insert 5, then delete 0; update demo_length after each success; return 0.
.text
.global main
.type main, %function
main:
        stp x29, x30, [sp, #-16]!
    mov x29, sp

    // Insert 5 into the array
    ldr x0, =demo_array
    ldr x1, =demo_length
    ldur x1, [x1, #0]
    ldr x2, =demo_capacity
    ldur x2, [x2, #0]
    mov x3, #5
    bl insert

    // Update length after successful insertion
    cmp x0, #0
    b.lt main_delete
    ldr x1, =demo_length
    stur x0, [x1, #0]

main_delete:
    // Delete 0 from the array
    ldr x0, =demo_array
    ldr x1, =demo_length
    ldur x1, [x1, #0]
    mov x2, #0
    bl delete

    // Update length after successful deletion
    cmp x0, #0
    b.lt main_done
    ldr x1, =demo_length
    stur x0, [x1, #0]

main_done:
    mov x0, #0
    ldp x29, x30, [sp], #16
    ret
.size main, .-main
.section .note.GNU-stack,"",@progbits

.data
.balign 8
.global demo_array, demo_length, demo_capacity
demo_array: .quad -4, 0, 9, 0, 0, 0, 0, 0
demo_length: .quad 3
demo_capacity: .quad 8
