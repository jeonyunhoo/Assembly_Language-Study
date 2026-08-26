"main":
        push    rbp
        mov     rbp, rsp
        mov     DWORD PTR [rbp-4], 2
        mov     DWORD PTR [rbp-8], 5
        jmp     .L2
.L6:
        mov     eax, DWORD PTR [rbp-4]
        cmp     eax, DWORD PTR [rbp-8]
        jle     .L3
        sub     DWORD PTR [rbp-4], 1
        jmp     .L4
.L3:
        mov     eax, DWORD PTR [rbp-4]
        cmp     eax, DWORD PTR [rbp-8]
        jge     .L4
        sub     DWORD PTR [rbp-8], 1
.L4:
        mov     eax, DWORD PTR [rbp-4]
        cmp     eax, DWORD PTR [rbp-8]
        je      .L7
.L2:
        mov     eax, DWORD PTR [rbp-4]
        cmp     eax, DWORD PTR [rbp-8]
        jne     .L6
        jmp     .L8
.L7:
        nop
.L8:
        nop
        pop     rbp
        ret