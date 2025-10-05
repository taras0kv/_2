.386
.model flat, stdcall
option casemap:none

includelib kernel32.lib
includelib user32.lib
includelib gdi32.lib

MessageBoxA proto :dword, :dword, :dword, :dword
ExitProcess proto :dword

.data
    caption db " ‚≥ÚÍ‡",0
    message db "     @@@@",13,10
            db "    @@@@@@",13,10
            db "   @@@@@@@@",13,10
            db "  @@@@  @@@@",13,10
            db " @@@@    @@@@",13,10
            db "@@@@      @@@@",13,10
            db " @@@@    @@@@",13,10
            db "  @@@@  @@@@",13,10
            db "   @@@@@@@@",13,10
            db "    @@@@@@",13,10
            db "     @@@@",13,10
            db "      ||",13,10
            db "      ||",13,10
            db "      ||",13,10
            db "     /\\",13,10
            db "    /  \\",13,10
            db "   /    \\",13,10,0

.code
start:
    push 0
    push offset caption
    push offset message
    push 0
    call MessageBoxA
    
    push 0
    call ExitProcess
end start