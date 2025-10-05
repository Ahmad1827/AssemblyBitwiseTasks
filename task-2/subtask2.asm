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

section .text
    global sort_events
    extern printf

sort_events:
    ;; DO NOT MODIFY
    enter 0, 0
    pusha

    mov ebx, [ebp + 8]      ; events
    mov ecx, [ebp + 12]     ; length
    ;; DO NOT MODIFY

    ;; Your code starts here
    xor esi, esi ; esi = 0
    xor edi, edi ; edi = 0
    for: ; bubble sort impl
        cmp esi, ecx ; esi este indexul pe care il incrementam pana ajunge la val ecx
        jge end_for ; cand ajunge la ecx sau mai sus se term forul
        mov edi, esi 
        inc edi ; edi este 'j-ul' care merge de la i + 1 la n (din probl normale)
        for2:
        ; retin in ecx temporar ce e in edi pt a il folosi pt a lua elementul curent din element
            cmp edi, ecx ; voi schimba edi-ul de mii de ori pt ca nu am registre disp
            jge end_for2
            mov ecx, edi
            mov edi, esi 
            imul edi, event_size
            add edi, ebx 
            mov al, byte [edi + event_valid]
            mov edi, ecx 
            imul edi, event_size
            add edi, ebx 
            mov dl, byte [edi + event_valid]
            cmp al, dl
            jl interchange ; verificam campul valid
            jg next
            mov edi, esi 
            imul edi, event_size
            add edi, ebx 
            mov ax, word [edi + event_dates + date_year]
            mov edi, ecx 
            imul edi, event_size
            add edi, ebx 
            mov dx, word [edi + event_dates + date_year]
            cmp ax, dx
            jg interchange ; campul year
            jl next
            mov edi, esi 
            imul edi, event_size
            add edi, ebx 
            mov al, byte [edi + event_dates + date_month]
            mov edi, ecx 
            imul edi, event_size
            add edi, ebx 
            mov dl, byte [edi + event_dates + date_month]
            cmp al, dl 
            jg interchange ; campul month
            jl next
            mov edi, esi 
            imul edi, event_size
            add edi, ebx 
            mov al, byte [edi + event_dates + date_day]
            mov edi, ecx 
            imul edi, event_size
            add edi, ebx 
            mov dl, byte [edi + event_dates + date_day]
            cmp al, dl ; campul day
            jg interchange
            je compare_name ; daca totul  a fost egal pana acm trecem  sa comp numele
            jl next
            compare_name: ; implementare greoaie (sorry dar e corect)
                mov edi, esi ; din lipsa de registre pt a face un simplu loop
                ; am verificat toti bytesii posibili din fiecare nume
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name]
                cmp eax, edx
                jb interchange
                ja next
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 4]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 4]
                cmp eax, edx
                jb interchange
                ja next
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 8]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 8]
                cmp eax, edx
                jb interchange
                ja next
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 12]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 12]
                cmp eax, edx
                jb interchange
                ja next
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 16]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 16]
                cmp eax, edx
                jb interchange
                ja next
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 20]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 20]
                cmp eax, edx
                jb interchange
                ja next
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 24]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 24]
                cmp eax, edx
                jb interchange
                ja next
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 27]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 27]
                cmp eax, edx
                jb interchange
                ja next
            interchange:
            ; implementare greoaie (again, sorry dar teoretic e corect)
            ; din lipsa de registre pt a  imi face un loop simplu am recurs la a verif
            ; toti bytesii (din 4 in 4)
            ; (am  incercat tot dar din criza de timp si nervi am recurs la o implementare
            ; ... dar corecta nonetheless
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name]
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name], edx
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name], eax;

                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 4]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 4]
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 4], edx
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 4], eax;

                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 8]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 8]
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 8], edx
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 8], eax;

                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 12]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 12]
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 12], edx
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 12], eax;

                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 16]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 16]
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 16], edx
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 16], eax;
                
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 20]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 20]
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 20], edx
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 20], eax;

                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 24]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 24]
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 24], edx
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 24], eax;

                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov eax, dword [edi + event_name + 27]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov edx, dword [edi + event_name + 27]
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 27], edx
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov dword [edi + event_name + 27], eax;
                ; in rest interschimbam toate campurile in mod rudimentar
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov al, byte [edi + event_valid]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov dl, byte [edi + event_valid]
                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov byte [edi + event_valid], dl
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov byte [edi + event_valid], al;

                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov ax, word [edi + event_dates + date_year]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov dx, word [edi + event_dates + date_year]
                mov edi, esi
                imul edi, event_size
                add edi, ebx 
                mov word [edi + event_dates + date_year], dx
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov word [edi + event_dates + date_year], ax

                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov al, byte [edi + event_dates + date_month]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov dl, byte [edi + event_dates + date_month]
                mov edi, esi
                imul edi, event_size
                add edi, ebx 
                mov byte [edi + event_dates + date_month], dl
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov byte [edi + event_dates + date_month], al

                mov edi, esi 
                imul edi, event_size
                add edi, ebx 
                mov al, byte [edi + event_dates + date_day]
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov dl, byte [edi + event_dates + date_day]
                mov edi, esi
                imul edi, event_size
                add edi, ebx 
                mov byte [edi + event_dates + date_day], dl
                mov edi, ecx 
                imul edi, event_size
                add edi, ebx 
                mov byte [edi + event_dates + date_day], al
            end_comp:
            next:
                mov edi, ecx
                mov ecx, [ebp + 12]
                inc edi
                jmp for2
                
        end_for2:
            inc esi
            jmp for
    end_for:

    ;; Your code ends here

    ;; DO NOT MODIFY
    popa
    leave
    ret
    ;; DO NOT MODIFY