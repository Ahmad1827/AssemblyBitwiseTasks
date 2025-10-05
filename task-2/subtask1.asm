%include "../include/io.mac"

; declare your structs here
struc date ; structra date
    day: resb 1
    month: resb 1
    year: resw 1
endstruc
date_size equ 4
struc event
    name: resb 31
    valid: resb 1
    dates: resb date_size
endstruc

date_day equ 0 ; offset 0 pt ca e primul elem
date_month equ 1 ; offset 1 pt  ca e al doilea elem si cel anterior are doar un byte
date_year equ 2 ; same as above
event_name equ 0 ; primul elem (31 bytes rezervati 0-30)
event_valid equ 31 ; al doilea elem (equ 31 imd dupa 0-30)
event_dates equ 32 ; cel de sus ocupa 1 byte deci poz este imd dupa

section .data

section .text
    global check_events
    extern printf

check_events:
    ;; DO NOT MODIFY
    enter 0,0
    pusha

    mov ebx, [ebp + 8]      ; events
    mov ecx, [ebp + 12]     ; length
    ;; DO NOT MODIFY

    ;; Your code starts here
    xor esi, esi ; esi = 0
    for:
        cmp esi, ecx ; esi este indexul pe care il incrementam pana ajunge la val ecx
        jge end_for ; cand ajunge la ecx sau mai sus se term forul
        mov edi, esi ;
        imul edi, event_size
        add edi, ebx ; toate cele 3 de sus reprez edi = ebx + esi * event_size deci = &events[esi]
        movzx eax, word [edi + event_dates + date_year] ; events[esi].dates.year
        cmp eax, 1990 
        jl invalids ; daca anul < 1990 invalid
        cmp eax, 2030
        jg invalids ; daca anul > 2030 invalid
        movzx eax, byte [edi + event_dates + date_month] ; events[esi].dates.month
        cmp eax, 1
        jl invalids ; daca luna < 1 invalid
        cmp eax, 12
        jg invalids ; daca luna > 12 invalid
        movzx eax, byte [edi + event_dates + date_day] ; eax = events[esi].dates.day
        movzx edx, byte [edi + event_dates + date_month] ; edx = events[esi].dates.month
        cmp edx, 1 ; mai jos verificam pt fiecare tip de luna (28,30,31)
        jz dayo
        cmp edx, 2
        jz feb
        cmp edx, 3
        jz dayo
        cmp edx, 5
        jz dayo
        cmp edx, 7
        jz dayo
        cmp edx, 8
        jz dayo
        cmp edx, 10
        jz dayo
        cmp edx, 12
        jz dayo
        cmp edx, 4
        jz dayt
        cmp edx, 6
        jz dayt
        cmp edx, 9
        jz dayt
        cmp edx, 11
        jz dayt
        cmp eax, 1
        jl invalids ; daca ziua < 1 invalid
        jmp valids
        inc esi
        jmp for
    dayo:
        cmp eax, 31
        jg invalids
        jmp valids
    dayt:
        cmp eax, 30
        jg invalids
        jmp valids
    feb:
        cmp eax, 28
        jg invalids
        jmp valids
    invalids:
        inc esi
        mov byte [edi + event_valid], 0
        jmp for
    valids:
        inc esi
        mov byte [edi + event_valid], 1
        jmp for
    end_for:

    ;; Your code ends here

    ;; DO NOT MODIFY
    popa
    leave
    ret
    ;; DO NOT MODIFY