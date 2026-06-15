global ft_strdup

extern malloc

extern ft_strlen
extern ft_strcpy

section .text

ft_strdup:
        push rdi                ; sauvegarde s (car malloc ecrase des registres)

        call ft_strlen          ; rax = longueur de s

        inc rax                 ; +1 pour '\0'

        mov rdi, rax            ; malloc(size)
        call malloc wrt ..plt   ; wrt ..plt -> relocation 64-bit, compatible PIE

        test rax, rax
        je .error

        pop rsi                 ; rsi = s original
        mov rdi, rax            ; rdi = dest
        call ft_strcpy

        ret

.error:
        pop rdi
        xor rax, rax
        ret

; fix GNU-stack
section .note.GNU-stack noalloc noexec nowrite progbits