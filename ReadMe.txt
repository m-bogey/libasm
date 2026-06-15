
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

Il faut passer par un registre, exemple:
mov dl, [rsi + rax]
mov [rdi + rax], dl


COMMANDE:

CMP <A>, <B> : comparaison de valeurs numeriques
JMP <label>  : saut inconditionnel

JE <label>   : effectue un saut si A = B
JNE <label>  : effectue un saut si A != B

JG <label>   : effectue un saut si A > B
JL <label>   : effectue un saut si A < B

JGE <label>  : effectue un saut si A >= B
JLE <label>  : effectue un saut si A <= B


                -no-pie                wrt ..plt
Qui ?            Linker                NASM
Effet            Désactive PIE         Rend le code compatible PIE
Adresses fixes ? Oui                   Non, reste ASLR
