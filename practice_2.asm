;Enter Status code : 255
;converted Hex : FF
;status Count : 2





.model  small
.stack 100h
.data

dec1 db "Enter Status code: $"
hex db 13,10, "Converted hex : $"
stutus db 13,10,"Status Count: $"
buffer db 6 dup (?) 


.code


main proc
    mov ax, @data
    mov ds, ax
      
     ;decimal msg print 
     lea dx, dec1
     mov ah, 9
     int 21h
     
mov si, 0

read_digit:
    mov ah, 1
    int 21h

    cmp al, 13
    je convert_hex

    sub al, 30h

    xor ah, ah
    mov bx, ax          ; BX = entered digit

    mov ax, si
    mov cx, 10
    mul cx              ; AX = previous number * 10

    add ax, bx          ; AX = AX + new digit
    mov si, ax          ; save updated number

    jmp read_digit
     
     convert_hex:
     mov ax, si   ;ax= 255
     mov bx, 16
     mov cx, 0
     
     div_hex:
     xor dx, dx  ; dx =0, mem clear, reset
     div bx     ; ax= diividend, bx = divisor
     inc cx  
     push dx    ;remainder store in stack
     cmp ax, 0
     jne  div_hex   ;jumpn if not equal to
     
     
     mov bp, cx    ;cx = 2, hex digit save 
      
    ;hex msg print
    lea dx, hex
    mov ah, 9
    int 21h    
    
    mov cx, bp
    
    print_hex:  ;hex digit print
    pop dx  ;0-9,  A-F
    cmp dl, 9
    jbe  hex_show    ;jump if below or equal
    
    ;else
    add dl, 7      ;10,11,12,13,14,15
    
    hex_show:
    add dl, 48     ;convert to ascii
    mov ah, 2
    int 21h
    
    
    loop print_hex
    
    
    
     
    exit:
    mov ah, 4ch 
    int 21h
    
    
    main endp
end main



















    
