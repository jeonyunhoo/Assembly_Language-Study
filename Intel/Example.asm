main:
    ; 1. 함수 프롤로그 (스택 프레임 생성)
    push    rbp
    mov     rbp, rsp

    ; 2. 변수 선언 및 값 할당
    mov     DWORD PTR [rbp-4], 5      ; int a = 5; (스택 메모리에 5 저장)
    mov     DWORD PTR [rbp-8], 10     ; int b = 10; (스택 메모리에 10 저장)

    ; 3. 덧셈 연산 수행 (a + b)
    mov     eax, DWORD PTR [rbp-4]    ; eax 레지스터로 a의 값(5)을 가져옴
    add     eax, DWORD PTR [rbp-8]    ; eax에 b의 값(10)을 더함 (eax = 15)
    mov     DWORD PTR [rbp-12], eax   ; result = eax; (결과값 15를 스택에 저장)

    ; 4. 리턴값 설정 및 함수 에필로그
    mov     eax, 0                    ; return 0; (반환값은 eax에 저장)
    pop     rbp
    ret ; return 역할
; 세미콜론이 주석