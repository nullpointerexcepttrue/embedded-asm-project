org 100h

;===============================
; VGA 320x200x256 Gradient Fade
;===============================

; set the mode 13h (320x200, 256 colors)
mov ax, 0013h
int 10h

; ES -> VGA memory (A000h)
mov ax, 0A000h
mov es, ax
xor di, di

; draw a horizontal color gradient across the screen
mov cx, 200           ; for each row
row_loop:
    push cx
    mov cx, 320/2     ; 2 pixels per write (word)
    mov dx, 0          ; start color

col_loop:
    mov ah, dl         ; duplicate color in AH:AL
    mov al, dl
    stosw              ; store two pixels at once
    inc dl             ; next color
    jnz col_loop       ; loop until wraparound

    pop cx
    loop row_loop

; now, perform a smooth fade effect
mov bx, 64            ; fade cycles
fade_loop:
    push bx
    mov cx, 320*200
    mov di, 0
fade_each_pixel:
    mov al, es:[di]
    shr al, 1          ; halve brightness
    stosb
    loop fade_each_pixel
    pop bx
    dec bx
    jnz fade_loop

; wait for key
mov ah, 0
int 16h

; back to text mode
mov ax, 0003h
int 10h
ret
