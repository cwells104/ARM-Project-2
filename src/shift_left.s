// x0=array, x1=from, x2=to; move [from,to) one slot left, copying forward.
.text
.global shift_left
.type shift_left, %function
shift_left:
   left_loop:
    cmp x1, x2
    b.hs left_done

    lsl x3, x1, #3
    add x3, x0, x3

    ldur x4, [x3, #0]
    stur x4, [x3, #-8]

    add x1, x1, #1
    b left_loop

left_done:
    ret
.size shift_left, .-shift_left
.section .note.GNU-stack,"",@progbits
