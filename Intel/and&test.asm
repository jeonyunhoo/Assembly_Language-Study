"main":
    push rbp
    mov rbp, rsp

    mov DWORD PTR [rbp-4], 3
    mov DWORD PTR [rbp-8], 1

    mov eax, DWORD PTR [rbp-4]
    test eax, DWORD PTR [rbp-8] ; and 연산 후 eax에 값을 저장하지 않음

    and eax, DWORD PTR [rbp-8] ; and 연산 후 eax에 값을 저장함