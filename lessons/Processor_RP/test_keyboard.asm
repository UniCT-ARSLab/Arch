
	mov r0,#0x120
	mov r2,#0x100
loop
	ldr r1,[r0]
	str r1,[r2]
	b loop

