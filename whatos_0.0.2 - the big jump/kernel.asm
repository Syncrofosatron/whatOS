;kernel.asm

[org 0x1000]
BITS 16

cli

lgdt [gdt_descriptor]

mov eax, cr0
or eax, 0x1
mov cr0, eax

jmp CODE_SEG:init_pm

gdt_start:

gdt_null:
    dd 0x0
    dd 0x0
    
gdt_code:
    dw 0xffff
    dw 0x0
    db 0x0
    db 10011010b
    db 11001111b
    db 0x0
    
gdt_data:
    dw 0xffff
    dw 0x0
    db 0x0
    db 10010010b
    db 11001111b
    db 0x0
    
gdt_end:

gdt_descriptor:
    dw gdt_end - gdt_start - 1
    dd gdt_start
    
CODE_SEG equ gdt_code - gdt_start
DATA_SEG equ gdt_data - gdt_start

[BITS 32]

init_pm:
    mov ax, DATA_SEG
    mov ds, ax
    mov ss, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    
    mov ebp, 0x90000
    mov esp, ebp
    
    mov ebx, msg_pm
    mov edx, 0xb8000
    add edx, 1440
    mov ah, 0x1f
    
print_string_pm:
    mov al, [ebx]
    cmp al, 0
    je hang
    mov [edx], ax
    add ebx, 1
    add edx, 2
    jmp print_string_pm
    
hang:
    jmp $
    
msg_pm db 'Landed on 32-BIT Protected Mode.', 0