; kernel.asm

[org 0x1000]

      mov bx, kernel_message
      call print_string_kernel
      jmp $
      
print_string_kernel:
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
      
kernel_message db 'Kernel here, I will take it from here.', 0