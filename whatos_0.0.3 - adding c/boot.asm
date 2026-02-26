; boot.asm

BITS 16

[org 0x7c00]
mov [BOOT_DRIVE], dl

mov bp, 0x8000
mov sp, bp

xor ax, ax
mov ds, ax
mov es, ax

mov bx, 0x1000
mov ah, 0x02
mov al, 15
mov ch, 0
mov dh, 0
mov cl, 2

mov dl, [BOOT_DRIVE]
int 0x13

BOOT_DRIVE db 0

jc disk_error

mov bx, msg_success
call print_string_func

jmp 0x1000

disk_error:
      mov bx, msg_error
      call print_string_func
      jmp $

print_string_func:
    mov ah, 0x0e
.loop:
    mov al, [bx]
    cmp al, 0
    je .done
    int 0x10
    add bx, 1
    jmp .loop
.done:
    ret

msg_success db 'Loading kernel...', 0
msg_error db 'Disk read failed!', 0

times 510-($-$$) db 0

dw 0xaa55
