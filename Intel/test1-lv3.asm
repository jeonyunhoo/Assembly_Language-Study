"main":
    push rbp
    mov rbp, rsp

    mov DWORD PTR [rbp-16], 10
    mov DWORD PTR [rbp-12], 20
    mov DWORD PTR [rbp-8], 30
    mov DWORD PTR [rbp-4], 0

    mov DWORD PTR [rbp-20], 0
    mov DWORD PTR [rbp-24], 0

    .L1:
        mov eax, DWORD PTR [rbp-24]
        cmp eax, 3
        jge .E

        movsxd rax, eax
        mov ebx, DWORD PTR [rbp-20]

        add ebx, DWORD PTR [rbp+rax*4]
        mov DWORD PTR [rbp-20], ecx

        inc DWORD PTR [rbp-24]

        jmp .L1
    
    .E:
        mov eax, 0
        pop rbp
        ret