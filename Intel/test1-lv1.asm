"main":
    push rbp
    mov rbp, rsp

    mov DWORD PTR [rbp-4], 0 ; total
    mov DWORD PTR [rbp-8], 1 ; i
   
    .L1:
        mov eax, DWORD PTR [rbp-8]
        mov ebx, DWORD PTR [rbp-4]
        cmp eax, 5
        jg .L2

        add ebx, eax
        mov DWORD PTR [rbp-4], ebx

        add eax, 1
        mov DWORD PTR [rbp-8], eax

        jmp .L1

    .L2:
        mov eax, 0
        pop rbp
        ret    