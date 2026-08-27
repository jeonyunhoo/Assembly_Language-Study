"main":
        push    rbp
        mov     rbp, rsp
        mov     DWORD PTR [rbp-4], 2 ; 변수 선언 like int a = 2;
        mov     DWORD PTR [rbp-8], 5 ; 변수 선언 like int b = 5;
        jmp     .L2
.L6:
        mov     eax, DWORD PTR [rbp-4] ; eax에 rbp-4의 값(2)를 담음
        cmp     eax, DWORD PTR [rbp-8] ; eax의 값과 rbp-8의 값을 비교함
        jle     .L3 ; eax가 rbp-8보다 더 작거나 같을 때 .L3으로 강제 이동
        sub     DWORD PTR [rbp-4], 1 ; rbp-4의 값에서 1을 차감함
        jmp     .L4 ; .L4로 강제 이동
.L3:
        mov     eax, DWORD PTR [rbp-4]
        cmp     eax, DWORD PTR [rbp-8]
        jge     .L4 ; 기준값이 크거나 같을 때 .L4로 이동
        sub     DWORD PTR [rbp-8], 1 ; rbp-8의 값에서 1을 차감함
.L4:
        mov     eax, DWORD PTR [rbp-4]
        cmp     eax, DWORD PTR [rbp-8]
        je      .L7 ; ZF = 1이라면 .L7로 이동 아니라면 아래(.L2)로
.L2:
        mov     eax, DWORD PTR [rbp-4] 
        cmp     eax, DWORD PTR [rbp-8]
        jne     .L6 ; 비교값이 다르거나 0이 아닐 때 ZF = 0일 때 .L6으로 이동
        jmp     .L8 ; 강제로 .L8로 넘김
.L7:
        nop
.L8:
        nop
        pop     rbp
        ret
; 즉 이 코드는 두 값이 서로 같아질 때 까지 차감을 하며 큰 수를 작은 수에 맞추는 아주 간단한 코드를 이리도 길게 나열한 것이다.