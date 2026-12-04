// x0=array, x1=length, x2=value -> x0=lower-bound index.
.text
.global find_position
.type find_position, %function
find_position:
      mov x3, #0

search_loop:
    cmp x3, x1
    b.hs search_done

    ldur x4, [x0, #0]
    cmp x4, x2
    b.ge search_done

    add x0, x0, #8
    add x3, x3, #1
    b search_loop

search_done:
    mov x0, x3
    ret
.size find_position, .-find_position
.section .note.GNU-stack,"",@progbits
