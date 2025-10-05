%include "../include/io.mac"

extern printf
global check_row
global check_column
global check_box
; you can declare any helper variables in .data or .bss

section .text


; int check_row(char* sudoku, int row);
check_row:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int row 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here
    xor ecx, ecx
    for:
        cmp ecx, 9 ; se repeta forul de 9 ori
        jge end
        mov edi, ecx ; edi este indexul pe care il folosim in urm for care incepede la ecx + 1
        inc edi
        ; ebx = edx*9 + ecx care ne duce direct la linia si coloana dorita
        mov ebx, edx
        imul ebx, 8
        add ebx, edx
        add ebx, ecx 
        movzx eax, byte [esi + ebx]
        ; nu puteam face direct in [] acea op pt ca aveam nevoie de putere de 2 pt a inmulti
        cmp eax, 1 ; verifica ca celula sa aibe o valoare valida
        jl end_check
        cmp eax, 9
        jg end_check
        for2:
            cmp edi, 9
            jge end2
            mov ebx, edx
            imul ebx, 8
            add ebx, edx
            add ebx, edi
            movzx ebx, byte [esi + ebx] ; ebx o sa aibe valoarea (unu ca unu) celulelor din dr
            cmp ebx, 1
            jl end_check
            cmp ebx, 9
            jg end_check
            cmp eax, ebx ; daca sunt egale atunci e invalid
            je end_check
            inc edi
            jmp for2
        end2:
        inc ecx
        jmp for
    end_check:
        mov eax, 2
        jmp endend
    end:
        mov eax, 1
    endend:


    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this row is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_row:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY

; int check_column(char* sudoku, int column);
check_column:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int column 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here

    xor ecx, ecx
    for_2:
        cmp ecx, 9
        jge end_2
        ; cam acelasi algoritm ca la verif pe linie doar ca incrementam variabila
        ; pe care o inmultim cu 9 pt a ne duce in jos si nu in dreapta
        mov edi, ecx
        inc edi
        mov ebx, ecx
        imul ebx, 9
        add ebx, edx
        movzx eax, byte [esi + ebx] 
        cmp eax, 1
        jl end_check_2
        cmp eax, 9
        jg end_check_2
        for2_2:
            cmp edi, 9
            jge end2_2
            mov ebx, edi
            imul ebx, 9
            add ebx, edx
            movzx ebx, byte [esi + ebx]
            cmp ebx, 1
            jl end_check_2
            cmp ebx, 9
            jg end_check_2
            cmp eax, ebx
            je end_check_2
            inc edi
            jmp for2_2
        end2_2:
        inc ecx
        jmp for_2
    end_check_2:
        mov eax, 2
        jmp endend_2
    end_2:
        mov eax, 1
    endend_2:

    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this column is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_column:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY


; int check_box(char* sudoku, int box);
check_box:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int box 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here
    xor ecx, ecx
    ; calculam coloana si linia de unde trb sa incepem (vrem sa luam top left)
    cmp edx, 3 ; daca boxul are val < 3 atunci incepem pe linia 0
    jl linia_0
    cmp edx, 6 ; < 6 si > 3 atunci linia 3
    jl linia_3
    jmp linia_6 ; rest linia 6
    linia_0:
        mov ecx, 0
        jmp cont
    linia_3:
        mov ecx, 3
        jmp cont
    linia_6:
        mov ecx, 6
    cont:
        xor ebx, ebx
        cmp edx, 0 ; coloanele le calculam una cate una pt fiecare box posibil
        je coloana_0
        cmp edx, 1
        je coloana_3
        cmp edx, 2
        je coloana_6
        cmp edx, 3
        je coloana_0
        cmp edx, 4
        je coloana_3
        cmp edx, 5
        je coloana_6
        cmp edx, 6
        je coloana_0
        cmp edx, 7
        je coloana_3
        cmp edx, 8
        je coloana_6
    coloana_0:
        mov ebx, 0
        jmp init
    coloana_3:
        mov ebx, 3
        jmp init
    coloana_6: 
        mov ebx, 6
    init:
    mov edi, 1
    imul ecx, 9
    add ecx, ebx
    for_3: ; repetam algoritmul pt fiecare celula din box
        ; comparam toate elementele intre ele una cate una fara sa comparam
        ; 2 elemente de pe aceeasi pozitie

        ; edi reprezinta pozitia din box a elementului curent
        ; pozitiile fiind  de la  1  la 9 de la stanga la dreapta, si sus in jos
        cmp edi, 1
        je initialize1
        cmp edi, 2
        je initialize2
        cmp edi, 3
        je initialize3
        cmp edi, 4
        je initialize4
        cmp edi, 5
        je initialize5
        cmp edi, 6
        je initialize6
        cmp edi, 7
        je initialize7
        cmp edi, 8
        je initialize8
        jmp end_3
        initialize1:
            movzx eax, byte [esi + ecx]
            jmp finish
        initialize2:
            inc ecx
            movzx eax, byte [esi + ecx]
            dec ecx
            jmp finish
        initialize3:
            inc ecx
            inc ecx
            movzx eax, byte [esi + ecx]
            dec ecx
            dec ecx
            jmp finish
        initialize4:
            add ecx, 9
            movzx eax, byte [esi + ecx]
            sub ecx, 9
            jmp finish
        initialize5:
            add ecx, 10
            movzx eax, byte [esi + ecx]
            sub ecx, 10
            jmp finish
        initialize6:
            add ecx, 11
            movzx eax, byte [esi + ecx]
            sub ecx, 11
            jmp finish
        initialize7:
            add ecx, 18
            movzx eax, byte [esi + ecx]
            sub ecx, 18
            jmp finish
        initialize8:
            add ecx, 19
            movzx eax, byte [esi + ecx]
            sub ecx, 19
            jmp finish
        finish:
        cmp eax, 1 ; verif daca eax  este valid
        jl end_check_3
        cmp eax, 9
        jg end_check_3
        cmp edi, 1  ; folosim edi pt a ne asigura ca nu verif 2 celule de pe aceeasi poz
        je skip1
        movzx ebx, byte [esi + ecx]
        cmp ebx, 1
        jl end_check_3
        cmp ebx, 9
        jg end_check_3
        cmp ebx, eax
        je end_check_3
        skip1:

        ; repetam logica pt celelalte 8 elemente din box
        cmp edi, 2
        je skip2
        add ecx, 1
        movzx ebx, byte [esi + ecx]
        cmp ebx, 1
        jl end_check_3
        cmp ebx, 9
        jg end_check_3
        cmp ebx, eax
        je end_check_3
        sub ecx, 1
        skip2:

        cmp edi, 3
        je skip3
        add ecx, 2
        movzx ebx, byte [esi + ecx]
        cmp ebx, 1
        jl end_check_3
        cmp ebx, 9
        jg end_check_3
        cmp ebx, eax
        je end_check_3
        sub ecx, 2
        skip3:

        cmp edi, 4
        je skip4
        add ecx, 9
        movzx ebx, byte [esi + ecx]
        cmp ebx, 1
        jl end_check_3
        cmp ebx, 9
        jg end_check_3
        cmp ebx, eax
        je end_check_3
        sub ecx, 9
        skip4:

        cmp edi, 5
        je skip5
        add ecx, 10
        movzx ebx, byte [esi + ecx]
        cmp ebx, 1
        jl end_check_3
        cmp ebx, 9
        jg end_check_3
        cmp ebx, eax
        je end_check_3
        sub ecx, 10
        skip5:

        cmp edi, 6
        je skip6
        add ecx, 11
        movzx ebx, byte [esi + ecx]
        cmp ebx, 1
        jl end_check_3
        cmp ebx, 9
        jg end_check_3
        cmp ebx, eax
        je end_check_3
        sub ecx, 11
        skip6:

        cmp edi, 7
        je skip7
        add ecx, 18
        movzx ebx, byte [esi + ecx]
        cmp ebx, 1
        jl end_check_3
        cmp ebx, 9
        jg end_check_3
        cmp ebx, eax
        je end_check_3
        sub ecx, 18
        skip7:

        cmp edi, 8
        je skip8
        add ecx, 19
        movzx ebx, byte [esi + ecx]
        cmp ebx, 1
        jl end_check_3
        cmp ebx, 9
        jg end_check_3
        cmp ebx, eax
        je end_check_3
        sub ecx, 19
        skip8:

        add ecx, 20
        movzx ebx, byte [esi + ecx]
        cmp ebx, 1
        jl end_check_3
        cmp ebx, 9
        jg end_check_3
        cmp ebx, eax
        je end_check_3
        sub ecx, 20

        inc edi
        jmp for_3

    end_check_3:
        mov eax, 2
        jmp endend_3
    end_3:
        mov eax, 1
    endend_3:

    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this box is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_box:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY
