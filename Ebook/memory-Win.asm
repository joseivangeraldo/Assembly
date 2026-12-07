section .data
size dd 4096 ; Memory size (4KB)

section .text
global _start
_start:
; Allocate 4KB of memory using VirtualAlloc
mov rdi, 0 ; Address: NULL, the system chooses the
,→ address
mov rsi, [size] ; Size of memory to allocate (4KB)
mov rdx, 0x3000 ; Allocation type: MEM_COMMIT | MEM_RESERVE
mov r8, 0x04 ; Protection: PAGE_READWRITE
mov rax, 0x00002000 ; System call number for VirtualAlloc
syscall     ; Continue processing...