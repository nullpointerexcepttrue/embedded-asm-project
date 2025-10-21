org 100h  ; .COM file

; set video mode 13h (320x200, 256 colors)
mov ah, 0
mov al, 13h
int 10h

; set ES:DI to point to VGA video memory (segment A000h)
mov ax, 0A000h
mov es, ax
xor di, di  ; start at offset 0000

mov cx, 320*200  ; total pixels
mov al, 0x0C     ; color index (bright red/orange)

rep stosb        ; fill screen with AL

; wait for a key to be pressed
mov ah, 0
int 16h

; restore text mode (mode 03h)
mov ah, 0
mov al, 3
int 10h

ret
