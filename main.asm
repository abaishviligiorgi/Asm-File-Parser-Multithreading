.686
.model flat, stdcall

includelib msvcrt.lib
includelib ucrt.lib
includelib legacy_stdio_definitions.lib

include AM_function.asm

extern _getch: proc
extern _putch: proc
extern gets: proc
extern puts: proc
extern getchar: proc
extern putchar: proc
extern printf: proc
extern scanf: proc
extern fopen: proc
extern fclose: proc
extern fwrite: proc
extern fread: proc
extern remove: proc
extern strlen: proc
extern rename: proc
extern sprintf: proc
extern sscanf: proc
extern fseek: proc
extern ftell: proc
extern malloc: proc
extern free: proc
extern fscanf: proc
extern exit: proc


.data

saxeli db "File_AM.txt", 0			;ამ ცვლადის საშვალებით გაიხსნება ფაილი
format db "r", 0					;ამ ცვლადში ინახება წაკითხვის ფორმატი
addres dd 0							;ამ ცვლადში ინახება ფაილი ID მისამართი 			
file_size dd 0						;ამ ფვლადში ინახება ფაილის სიგრძე (ფაილში არსებული ბაიტების რაოდენობა)
new_size dd 0						;realloc ნოწოდებული ახალი ზომა
file_ptr dd 0						;ამ ცვლადში ინახება ფაილის ობიექტების სიგრძე(ფაილში არსებული რიცხვების რაოდენობა)
buffer dq 0							;ამ ცვლადში ინახება რიცხვების ჯამი
counter dd 0						;ამ ცვლადში ინახება ამთლელი ინდექსი (რეგისტრის დამცავი რომ არ მოხდეს რეგისტრის გადავსება)
counter2 dd 0						;ამ ცვლადში ინახება საბოლოო ამთვლელი (გამყოფი)
finresult dd 0						;ამ ცვლადში ინახება საშვალო არითმეტიკული რიცხვი (საბოლოო შედეგი)

.code

main proc

;პროლოგი	
	push ebp
	mov ebp,esp
	sub esp,32

;ფაილის გახსნის ბლოკი
	push offset format
	push offset saxeli
	call fopen
	mov dword ptr [addres], eax

;შეცდომისგან დამცავი ნაწილი
	cmp eax,0
	je ender

;პოინტერზე მანიპულაციის ბლოკი(ამ შემთხვევაში გადავედით მასივის ბოლო ბაიტზე)
	push 2
	push 0
	push dword ptr [addres]
	call fseek
	add esp,12

;მთვლელი ბლოკი (დავთვალეთ რამდენბაიტიანია და ზომა შევინახეთ file_size ცვლადში)
	push dword ptr [addres]
	call ftell
	add esp,4
	mov dword ptr[file_size],eax

;რაოდენობის გადამყვანი ნაწილი(1 ბაიტიანი რაოდენობა გადავიყვანეთ 4 ბაიტიანზე)
	xor edx,edx
	mov ebx,4
	div ebx
	
	mov ebx,eax						;რიცხვების 4 ბაიტიანი რაოდენობა შევინახეთ ebx რეგისტრში

;ამ ბლოკით ვაბრუნებთ პოინტერს საწყის მისამართზე
	push 0
	push 0
	push dword ptr [addres]
	call fseek
	add esp,12

;heap მეხსიერების გამოყოფის ბლოკი (ამ შემთხვევაში გადაცემულია პირდაპირ ფაილის ზომა და მალოკმა გამოგვიყო ზუსტი ზომა)
	push dword ptr [file_size]
	call malloc
	add esp,4
	mov dword ptr [file_ptr],eax

;წაკითხვის ბლოკი (მალოკისგან გამოყოფილ ram-ის მეხსიერებაში ვწერთ ფაილში არსებულ ინფორმაციას)	
	push dword ptr[addres]
	push dword ptr[file_size]
	push 1
	push dword ptr[file_ptr]
	call fread
	add esp,16

;ფაილის დახურვის ბლოკი
	push dword ptr[addres]
	call fclose
	add esp,4

;ვიძახებთ საშვალო არითმეტიკულის დათვლის ფუნქციას
	call AM	
	jmp ender2

;პროგრამის შეცდომით დასრულება
ender:
	push 1
	call exit

;უსაფრთხო დახურვის ფუნქცია
ender2:
	push 0
	call exit
main endp
end main
