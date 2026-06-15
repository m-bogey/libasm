global ft_read
extern __errno_location

section .text

ft_read:
        mov rax, 0                      ; syscall read
        syscall

        cmp rax, 0
        jl .error

        ret

.error:
        neg rax                         ; -errno -> errno

        mov rdi, rax
        call __errno_location wrt ..plt ; rax = &errno

        mov [rax], edi                  ; errno = value

        mov rax, -1
        ret