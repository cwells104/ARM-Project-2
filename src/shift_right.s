// x0=array, x1=from, x2=to; move [from,to) one slot right, copying backward.
.text
.global shift_right
.type shift_right, %function
shift_right:
    right_loop:
    cmp x1, x2
    b.hs right_done

    sub x2, x2, #1
    lsl x3, x2, #3
    add x3, x0, x3

    ldur x4, [x3, #0]
    stur x4, [x3, #8]

    b right_loop

right_done:
    ret
.size shift_right, .-shift_right
.section .note.GNU-stack,"",@progbits
