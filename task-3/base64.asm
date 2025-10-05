%include "../include/io.mac"

extern printf
global base64

section .data
	alphabet db 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '+', '/'
	fmt db "%d", 10, 0

section .text

base64:
	;; DO NOT MODIFY

    push ebp
    mov ebp, esp
	pusha

	mov esi, [ebp + 8] ; source array
	mov ebx, [ebp + 12] ; n
	mov edi, [ebp + 16] ; dest array
	mov edx, [ebp + 20] ; pointer to dest length

	;; DO NOT MODIFY


	; -- Your code starts here --
	xor ecx, ecx
	for: ; cat timp avem 3 bytes disp repetam forul
		cmp ecx, ebx
		jge end
		xor eax, eax  ; eax = 0

		movzx edx, byte [esi + ecx] ;primul byte din esi il bagam in edx
		shl edx, 16 ; il punem cu 16 biti la stanga pt a face loc pt restul de 8 biti (2bytes)
		or eax, edx ; punem edx in eax

		movzx edx, byte [esi + ecx + 1] ;same pt al doilea byte
		shl edx, 8
		or eax, edx ; punem edx in eax pastrand in eax val veche a lui edx

		movzx edx, byte [esi + ecx + 2] ; --..--
		or eax, edx ; --..--
		inc ecx
		inc ecx
		inc ecx

		mov edx, eax ; mutam in edx toti ce i 3 bytes legati din eax
		shr edx, 18 ; mutam cu 18 biti la dreapta pt a pastra doar primii 6 biti
		; edx acm reprez un nr format din primii 6 biti
		mov edx, [alphabet + edx] ; transf acel nr in litera coresp
		mov [edi], edx ; punem pe poz curenta din edi litera dinedx
		inc edi ; incrementam pentru a pune urm val pe poz urm 
		mov edx, eax ; repetam procesul pt urmatoarele 3 seturi de 6 biti
		shr edx, 12
		and edx, 63 ; 63 = 0011 1111 in hex deci cand fac and atunci vor ramane valabile valorile
		; de pe primii 6 biti (adica se anuleaza restul (se fac 0 daca nu sunt deja))
		mov edx, [alphabet + edx]
		
		mov [edi], edx 
		inc edi
		; acelasi proces repetat
		mov edx, eax
		shr edx, 6
		and edx, 63
		mov edx, [alphabet + edx]
		mov [edi], edx
		inc edi

		mov edx, eax
		and edx, 63
		mov edx, [alphabet + edx]
		mov [edi], edx
		inc edi
		jmp for
	end:
	mov edx, [ebp + 20] ; pointer to dest length
	; AIci folosim o formula pt length (4 * (n / 3))
	mov ecx, ebx
	add ecx, 2
	mov eax, ecx
	xor edx, edx
	mov ecx, 3
	div ecx
	imul eax, 4
	mov edx, [ebp + 20] ; pointer to dest length
	mov [edx], eax
	; -- Your code ends here --


	;; DO NOT MODIFY

	popa
	leave
	ret

	;; DO NOT MODIFY