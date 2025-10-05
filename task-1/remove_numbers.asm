%include "../include/io.mac"

extern printf
global remove_numbers

section .data
	fmt db "%d", 10, 0

section .text

; function signature: 
; void remove_numbers(int *a, int n, int *target, int *ptr_len);

remove_numbers:
	;; DO NOT MODIFY
	push    ebp
	mov     ebp, esp
	pusha

	mov     esi, [ebp + 8] ; source array
	mov     ebx, [ebp + 12] ; n
	mov     edi, [ebp + 16] ; dest array
	mov     edx, [ebp + 20] ; pointer to dest length

	;; DO NOT MODIFY
   

	;; Your code starts here
		xor ecx, ecx  ; initializez cu 0 (metoda eficienta)
		xor eax, eax
		xor edx, edx
	for:
		cmp ecx, ebx ; daca indexul meu "ecx" ajunge mai mare decat n, iesim
		jge end_for ; finalul forului

		mov eax, [esi + ecx*4] ; eax devine elementul curent din arrayul sursa
		test eax, 1 ; testam daca eax este impar (fara sa schimbam eax-ul)
    	jnz skip ; daca are bitul 0 val 1 at este impar si trb sa trecem peste acel elem
		test eax, eax ; daca eax este 0 atunci trecem peste (putere a lui 2)
		jz skip 
		mov [edi + edx*4], ecx ; tinem minte ecx pt ca avem nevoie temp de el
		mov ecx, eax
		dec ecx ; ecx devine  eax - 1 pt a verifica eax & eax-1
		test eax, ecx ; daca eax & (eax - 1) = 0 atunci eax este putere a lui 2
		mov ecx, [edi + edx*4] ; mutam inapoi in ecx val originala a sa
		jz skip
		mov [edi + edx*4], eax ; daca trece de toate conditiile fara skip atunci elementul este valid
		inc ecx ; incrementam indexul arrayului sursa
		inc edx ; incrementam indexul arrayului dest
		jmp for ; repetam forul (pana la conditia de stop de la inceput)
	skip:
		inc ecx ; pt a sari peste un elem incrementam indexul pt sursa (nu pt dest!!)
		jmp for ; repetam forul
	end_for:
		mov ecx, edx ; introducem in ecx nr val totale din arrayul dest
		mov edx, [ebp + 20] ; reinitializam edx cu pointer la dest length
		mov [edx], ecx ; iar dest length devine lengthul calculat in program
	;; Your code ends here

	;; DO NOT MODIFY

	popa
	leave
	ret
	
	;; DO NOT MODIFY