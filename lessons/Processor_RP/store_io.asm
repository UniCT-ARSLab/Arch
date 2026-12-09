
	mov r0,#0x0100
	mov r1,#0x0
loop
	str r1,[r0]
	add r1,r1,#1
	b loop


