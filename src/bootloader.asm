.intel_syntax noprefix
.code16
.global init

init:
    lea si, string
    ;# move the memory address of the string array to source index register
    mov ah, 0xe
    ;# register ah is used to select function IDs, 0xe is the magic number for
    ;# Teletype Output (print a character and move the cursor once)

print:
    lodsb
    ;# basically does this:
    ;# move al, (si)        ;# load char
    ;# inc si               ;# move pointer by incrementing reg si by one
    cmp al, 0
    ;# compare the al register for the null byte (to check for the end of the
    ;# string)
    je end
    ;# if the value of the above instruction (cmp) is zero, jump to end
    ;# else do nothing.
    int 0x10
    ;# interrupt, cpu stops executing and runs the handler function registered
    ;# at index 0x10 which is the video services handler in the BIOS
    jmp print
    ;# jump to print to loop

end:
    hlt
    ;# just halt

string: .asciz "Hello, World."

;# most important part:
;# a bios will load the code if and only if its size is specifically 512 bytes,
;# and the last 2 bytes are 0x55 (511th) and 0xaa (512th) (little endian, so
;# 0xaa55)
;# so, the below line is 510 - (current code size).
.fill 510-(.-init), 1, 0
;# also adds the magic number to the end
.word 0xaa55
