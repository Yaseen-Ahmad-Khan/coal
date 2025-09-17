[org 0x0100] 
mov cx,5
ou_t:

mov bx,0
sub cx,1
jnz inner
jz e_nd
inner:

mov ax,[num + bx]
cmp ax,[num + bx + 2]
ja swap
jbe iterate

swap:
mov dx,[num + bx + 2]
mov [num + bx + 2],ax
mov [num + bx],dx

iterate: add bx,2
cmp bx,10
je ou_t
jne inner

e_nd:

mov ax, 0x4c00 
int 0x21

num: dw 6,1,2,9,0,10