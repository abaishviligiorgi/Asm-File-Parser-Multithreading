.data

saxeli db "global_AM.txt",0              ; Target file name string
format_w db "w",0                        ; File write mode descriptor
format_r db "r",0                        ; File read mode descriptor
format_a db "a",0                        ; File append mode descriptor (prevents truncation)
format_d db "%d",0                       ; Decimal integer format specifier
fsystem db "notepad global_AM.txt"       ; Execution command to display log in Notepad

addres       dq      0                   ; Unique identifier (Handle) for the opened file stream
memorys      dd      64                  ; Operational layout block for RAM diagnostic engine
             db      60 dup(0)   
memoryfree   dq      0                   ; Variable tracking available system physical memory
                                    
file_size    dq      0                   ; Absolute size of targeted file stream in bytes
file_ptr     dq      0                   ; High-performance pointer tracking dynamic text segment buffer

new_malloc   dq      0                   ; Master pointer for the geometric reallocation array

count_thread dq      0                   ; Tracks global absolute integer record counts
thread_ptr   dq      0                   ; Base work division constant for individual thread workers
remainder    dq      0                   ; Tracks arithmetic residue from work division loops

shekreba dq 6 dup(0)                    ; Global synchronized container array for individual thread sums

hthread dq 6 dup (0)                    ; Handle array keeping track of active thread states

shedegi dq 0                            ; Final calculated arithmetic mean result

.code

main proc

; --- Process Prologue ---
	push rbp
	mov rbp,rsp
	sub rsp,64

; --- File Initialization Block ---
	lea rcx, [fsystem]
	call system

; --- System RAM Diagnostic Subroutine ---
	lea rcx, [memorys]
	call GlobalMemoryStatusEx 
	
mov rax, qword ptr[memorys+16]			 
mov qword ptr [memoryfree], rax

; --- Low-Level File Stream Opener ---
	lea rcx, [saxeli]
	lea rdx, [format_r]
	call fopen
	mov qword ptr[addres],rax

; --- File Pointer Manipulator (Moves cursor to the end of the file) ---
	mov rcx, qword ptr[addres]
	mov rdx, 0
	mov r8,  2
	call fseek

; --- Computes Absolute Byte Sizing of the File ---
	mov rcx, qword ptr[addres]
	call ftell
	mov qword ptr[file_size],rax

; --- Resets File Cursor Back to Origin ---
	mov rcx, qword ptr[addres]
	mov rdx, 0
	mov r8,  0
	call fseek

; --- Allocates Host Heap Memory Scaled precisely by File Byte Size ---
	mov rcx, qword ptr[file_size]
	call malloc
	mov qword ptr[file_ptr],rax

; --- Bulk-Transfers Raw Text Stream directly into the Allocated RAM Segment ---
	mov rcx, qword ptr[file_ptr]
	mov rdx, 1
	mov r8,  qword ptr[file_size]
	mov r9,  qword ptr[addres]
	call fread

; --- Safely Disposes Active File Stream Link ---
	mov rcx, qword ptr[addres]
	call fclose

	mov rsi, qword ptr[file_ptr]

; --- Allocates Primary Dynamic Core Array for Parsing Integers ---
	mov rcx, 400
	call malloc
	mov qword ptr[new_malloc],rax

; --- Configures CPU Registers for Main Processing Cycle ---
	xor rax,rax
	xor rbx,rbx
	xor r10,r10
	xor r13,r13
	mov r15, 50
	mov r14,400

; --- High-Speed ASCII-to-Decimal Sanitizing Pipeline ---
AsciiToDec:
	mov al, byte ptr[rsi]
	inc rsi
	cmp al,20h
	je pointer
	cmp al, '0'
	jl next
	cmp al, '9'
	jg next
	sub al, 30h
	imul rbx,10
	add bl,al
	
; --- Global File Loop Counter Control Section ---
next:
	dec dword ptr[file_size]
	cmp dword ptr[file_size],0
	je last_number   
	jmp AsciiToDec

; --- Trailing Record Data Protection Block (Saves the final parsed integer) ---
last_number:
	mov r12,qword ptr[new_malloc]
	mov qword ptr [r12+r13*8],rbx
	xor rbx,rbx
	jmp threader

; --- Updates Main Data Array Pointer with Sanitized Integer ---
pointer:
	mov r12,qword ptr[new_malloc]
	mov qword ptr [r12+r13*8],rbx
	xor rbx,rbx
	inc r13
	cmp r13,r15
	je reallocer
	jmp AsciiToDec

; --- Geometric Core Expansion Subroutine (Doubles buffer size using shifting) ---
reallocer:
	shl r14,1
	mov rdx,r14
	shl r15,1
	lea r11, [new_malloc]
	mov rcx,qword ptr[r11]
	mov rdx,r14
	call realloc
	mov qword ptr[new_malloc],rax
	jmp AsciiToDec

; --- Variable Resource Configuration For Multi-Core Load Distribution ---
threader:
	mov qword ptr[count_thread],r13
 	mov rax,r13
	mov r10,6
	xor rdx,rdx
	div r10

	mov qword ptr[thread_ptr],rax
	mov qword ptr[remainder],rdx
	
	xor r14,r14
	lea r13, [hthread]

; --- Parallel CPU Thread Generation Loop ---
thread_loop:
	lea rcx, function
	mov rdx, 0
	mov r8, r14
	call _beginthread

; --- Thread Worker Protection and Exception Verification Filter ---	 
	cmp rax, -1
	je thread_failed  

	mov qword ptr[r13+r14*8],rax
	inc r14
	cmp r14, 5
	jle thread_loop
	jmp continue 

thread_failed:
	jmp ender2

; --- Multi-Core Barrier Synchronization Point (Halts main until all threads finish) ---
continue:
	mov rcx, 6
	lea rdx, [hthread]
	mov r8,1
	mov r9,-1
	call WaitForMultipleObjects

	xor rcx,rcx

; --- Preparing Shared Arrays For Final Mathematical Merging ---
last:
	mov rbx, qword ptr[count_thread]
	xor r14,r14
	xor r15,r15
	lea rsi,[shekreba]

; --- Compiles Sum Accumulations Across All Completed Thread Nodes ---
dajameba:
	add r15, qword ptr[rsi+r14*8]
	inc r14
	cmp r14, 5
	jle dajameba

; --- Arithmetic Mean Calculation Phase ---
	xor rdx,rdx
	mov rax,r15
	div rbx

; --- Stores Final Calculated Core Result ---
	mov qword ptr[shedegi],rax

; --- Safe Process Termination Block (Exit Code = 0) ---
ender:
mov rcx,0
call exit

; --- Emergency Abort Routine Vector (Exit Code = 1) ---
ender2:
mov rcx,1
call exit
main endp
end
