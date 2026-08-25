main:
    push    rbp
    mov     rbp, rsp

    push 10 ; ebp-4 위치
    push 20 ; ebp-8 위치

    pop eax ; 가장 위에 스택된 20을 가짐
    pop ebx ; 가장 위에 스택된 10을 가짐

    pop rbp
    ret