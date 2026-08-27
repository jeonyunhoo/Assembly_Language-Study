"main":
    push rbp
    mov rbp, rsp

    mov DWORD PTR [rbp-4], 0
    mov DWORD PTR [rbp-8], 0
    mov DWORD PTR [rbp-12], 1

    .L1:
        mov eax, DWORD PTR [rbp-12]
        cmp eax, 4
        jg .E

        and eax, 1
        jz .L2

        mov ecx, DWORD PTR [rbp-8]
        add ecx, eax
        mov DWORD PTR [rbp-8], ecx

        inc eax
        mov DWORD PTR [rbp-12], eax

        jmp .L2

    .L2:
        mov ebx, DWORD PTR [rbp-4]
        add ebx, eax
        mov DWORD PTR [rbp-4], ebx

        inc eax
        mov DWORD PTR [rbp-12], eax

        jmp .L1

    .E:
        mov eax, 0
        pop rbp
        ret