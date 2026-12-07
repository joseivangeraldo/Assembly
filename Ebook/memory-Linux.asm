section .data
size dd 4096 ; Size of memory to allocate (4KB)


section .text
global _start
_start: ; Allocate 4KB of anonymous memory using mmap
mov rdi, 0 ; Address (NULL, the kernel chooses the,→ address)
mov rsi, [size] ; Length (4KB)
mov rdx, 3 ; Prot (PROT_READ | PROT_WRITE)
mov r10, 34 ; Flags (MAP_PRIVATE | MAP_ANONYMOUS)
mov r8, -1 ; File descriptor (None, for anonymous,→ mapping)
mov r9, 0 ; Offset (0)
mov rax, 9 ; syscall number for mmap
syscall ; Continue processing...