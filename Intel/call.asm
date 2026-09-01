"def1":
        push    rbp
        mov     rbp, rsp

        mov     DWORD PTR [rbp-20], edi
        mov     DWORD PTR [rbp-4], 20

        mov     edx, DWORD PTR [rbp-20]
        mov     eax, DWORD PTR [rbp-4]

        add     eax, edx

        mov     DWORD PTR [rbp-8], eax
        mov     eax, DWORD PTR [rbp-8]

        pop     rbp
        ret

"main":
        push    rbp
        mov     rbp, rsp

        sub     rsp, 16

        mov     DWORD PTR [rbp-4], 10
        mov     eax, DWORD PTR [rbp-4]

        mov     edi, eax

        call    "def1"

        mov     DWORD PTR [rbp-4], eax

        mov     eax, 0

        leave
        ret