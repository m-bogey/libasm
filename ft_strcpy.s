global ft_strcpy

section .text

ft_strcpy:
        mov rax, 0      ; init la valeur de retour a 0

.loop:
        cmp byte [rsi + rax], 0
        je end

        mov dl, [rsi + rax] ; copie le char
        mov [rdi + rax], dl

        inc rax
        jmp .loop

end:
        mov dl, 0
        mov [rdi + rax], dl

        mov rax, rdi
        ret