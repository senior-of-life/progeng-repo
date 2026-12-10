section .text
    global _start
    extern __imp_ExitProcess

_start:
    sub rsp, 40

    mov rax, 4
    cqo
    mov rcx, 5
    idiv rcx
    imul rax, 2

    mov ecx, eax
    call [rel __imp_ExitProcess]
