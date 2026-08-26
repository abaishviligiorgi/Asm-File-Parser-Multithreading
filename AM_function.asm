EXTERNDEF new_malloc:qword
EXTERNDEF shekreba: qword
EXTERNDEF thread_ptr: qword
EXTERNDEF remainder: qword

.code
	
function proc

; --- Non-Volatile Register Stack Protection Phase ---
	push rax
	push rbx
	push rcx
	push r10
	push r11
	push rsi

; --- Register Configuration & Workload Distribution Analysis (Residue vs Baseline) ---
	mov rax,rcx
	mov rbx,rcx
	mov r10, qword ptr[thread_ptr]
	imul rax,r10
	cmp rcx,5
	je nashtiani

; --- Baseline Uniform Workload Execution Path ---
	mov rcx, qword ptr[thread_ptr]
	jmp unashto 

; --- Arithmetic Residue Handling Execution Path (Applies to the final core) ---
nashtiani:
	mov rcx, qword ptr[remainder]
	add rcx, qword ptr[thread_ptr]

; --- Bound Address Partition Base Pointer Synchronization ---
unashto:
	xor r11, r11
	mov rsi, qword ptr[new_malloc]

; --- Isolated Array Node Aggregation Loop ---
looper:
	add r11, qword ptr[rsi+rax*8]
	inc rax
	dec rcx
	jnz looper

; --- Synchronization of Accumulated Local Node Sum into the Shared Array Container ---
	lea rdi,[shekreba]
	mov qword ptr[rdi+rbx*8],r11

; --- Stack Epilogue: Restoring Non-Volatile Context Registers ---
	pop rsi
	pop r11
	pop r10
	pop rcx
	pop rbx
	pop rax

	ret
function endp
