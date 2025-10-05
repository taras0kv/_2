extrn ExitProcess: PROC
extrn GetStdHandle: PROC
extrn WriteConsoleA: PROC

.data
    msgWelcome  db "=== Calculator Program ===", 13, 10, 0
    msgResults  db "Calculation Results:", 13, 10, 0
    msgLine     db "-------------------", 13, 10, 0
    msgAdd      db "+ Addition:    44 + 2 = ", 0
    msgSub      db "- Subtraction: 13 - 5 = ", 0
    msgMul      db "* Multiplication: 2 * 5 = ", 0
    msgDiv      db "/ Division:    14 / 7 = ", 0
    msgNewLine  db 13, 10, 0

    outputNum   db 20 dup(0)
    bytesWritten dq 0
    hStdOutput  dq 0

.code
main PROC
    sub rsp, 28h

    ; Get console handle
    mov rcx, -11
    call GetStdHandle
    mov hStdOutput, rax

    ; Show welcome message
    lea rcx, msgWelcome
    call PrintString
    lea rcx, msgNewLine
    call PrintString

    ; Show results header
    lea rcx, msgResults
    call PrintString
    lea rcx, msgLine
    call PrintString

    ; Addition: 44 + 2
    lea rcx, msgAdd
    call PrintString
    mov rcx, 46
    call PrintNumber
    lea rcx, msgNewLine
    call PrintString

    ; Subtraction: 13 - 5
    lea rcx, msgSub
    call PrintString
    mov rcx, 8
    call PrintNumber
    lea rcx, msgNewLine
    call PrintString

    ; Multiplication: 2 * 5
    lea rcx, msgMul
    call PrintString
    mov rcx, 10
    call PrintNumber
    lea rcx, msgNewLine
    call PrintString

    ; Division: 14 / 7
    lea rcx, msgDiv
    call PrintString
    mov rcx, 2
    call PrintNumber
    lea rcx, msgNewLine
    call PrintString

    ; Show footer
    lea rcx, msgLine
    call PrintString
    lea rcx, msgNewLine
    call PrintString

    ; Exit program
    mov rcx, 0
    call ExitProcess
main ENDP

; Print string procedure
PrintString PROC
    push rsi
    mov rsi, rcx
    xor rcx, rcx

; Find string length
find_end:
    cmp byte ptr [rsi + rcx], 0
    je found_end
    inc rcx
    jmp find_end

; Output string to console
found_end:
    mov rdx, rsi
    mov r8, rcx
    lea r9, bytesWritten
    mov rcx, hStdOutput
    push 0
    pop qword ptr [rsp + 30h]
    call WriteConsoleA

    pop rsi
    ret
PrintString ENDP

; Print number procedure (RCX = number to print)
PrintNumber PROC
    push rbx
    push rdi
    push rsi
    
    mov rax, rcx
    lea rdi, outputNum
    add rdi, 18
    mov byte ptr [rdi], 0
    mov rbx, 10

; Convert number to string
convert_loop:
    dec rdi
    xor rdx, rdx
    div rbx
    add dl, '0'
    mov [rdi], dl
    test rax, rax
    jnz convert_loop

    ; Calculate string length
    mov rdx, rdi
    lea r8, outputNum
    add r8, 18
    sub r8, rdi

    ; Output number to console
    lea r9, bytesWritten
    mov rcx, hStdOutput
    push 0
    pop qword ptr [rsp + 30h]
    call WriteConsoleA

    pop rsi
    pop rdi
    pop rbx
    ret
PrintNumber ENDP

END