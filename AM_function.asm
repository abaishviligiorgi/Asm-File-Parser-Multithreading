.code
am proc

;main ბლოკიდან შემოტანილი მნიშვნელობები ბლოკი
	mov esi, dword ptr[file_ptr]
	xor eax,eax
	xor ecx,ecx

	;ascii კოდიდან სუფთა რიცხვებში გადაყვანის კოდი დამცავი ნაწილებით
looper:
	mov al, byte ptr[esi]
	inc esi
	cmp al,20h
	je adder
	imul ecx,10
	add cl,al
	sub cl, 30h
	
	dec ebx
	cmp ebx,0
	je ender 
	jmp looper

;შეკრების ბლოკი (კრებს 10000 რიცხვს და ინახავს ცვლადში რათა არ მოხდეს რეგისტრის გადავსება)
adder:
	add dword ptr [buffer],ecx						
	adc dword ptr [buffer+4],0						
	xor ecx,ecx
	inc [counter]
	cmp [counter], 10000
	je adder2 
	jmp looper

;გაყოფის ბლოკი (აქ უკვე ხდება ამ 10000 რიცხვის საშვალო არითმეტიკულის გამთვლა და შენახვა)
adder2:
	push eax
	push ebx
	mov eax, dword ptr [buffer]
	mov ebx, dword ptr [counter]
	xor edx,edx
	div ebx
	jmp final

;სტეკზე შენახული ინფორმაციის ამოღება და მთვლელი ინდექსის განულება
poper:
	pop ebx
	pop eax
	mov [counter],0
	jmp looper

;უკვე შექმნილი საშვალო არითმეტიკულების შეკრების და დათვლის ბლოკი (ითვლის რამდენი ცალი საშვალო არითმეტიკულია გამოყვანილი)
final:
	inc [counter2]
	add dword ptr[finresult],eax
	jmp poper

;დაყოფილი საშვალო არითმეტიკულების გაერთიანების და გაყოფის ბლოკი (აქ ხდება საბოლოო საშვალო არითმეტიკულის გამოთვლა)
ender:
	
	push eax
	push ebx
	mov eax, dword ptr[buffer]
	mov ebx, dword ptr [counter]
	xor edx,edx
	div ebx
	inc [counter2]
	pop ebx
	pop eax

	mov ebx, dword ptr [counter2]
	mov eax, dword ptr[finresult]
	xor edx,edx
	div ebx
	
ret
am endp