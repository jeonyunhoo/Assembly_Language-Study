"main":
    push rbp
    mov rbp, rsp

    _start:
        mov DWORD PTR [rbp-4], 10
        mov eax, DWORD PTR [rbp-4]
        call _def1 ; _def1을 부르며 10번줄의 주소를 저장

        mov DWORD PTR [rbp-4], eax ; 연산이 끝난 eax(30)을 rbp-4에 저장

        jmp _end

    _def1:
        mov DWORD PTR [rbp-8], 20
        add eax, DWORD PTR [rbp-8]
        ret ; 연산을 끝낸 뒤 call이 마지막으로 저장한 주소(10번줄로 돌아감)

    _end:
        mov eax, 0
        pop rbp
        ret