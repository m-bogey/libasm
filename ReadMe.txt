
l'ABI (la convention d'appel):

Sous Linux x86-64 (ABI System V, le cas le plus courant), les arguments arrivent dans les registres :

Registre	Utilisation
RDI	        1er argument
RSI     	2e argument
RDX     	3e argument
RCX     	4e argument
R8      	5e argument
R9      	6e argument
RAX     	retour


pour copier : mov [dest], [src]

Il faut passer par un registre :
mov dl, [rsi + rax]
mov [rdi + rax], dl