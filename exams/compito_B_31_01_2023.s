                 ;
                 ;       Compito B del 31/01/2023
                 ;
array            dcd     3,64,25,32,44,99,128,30
                 ;       lunghezza 8
sixteen          fill    8*4

media            fill    4

                 ;       R0 = numero di elementi
                 ;       R1 = puntatore all' elemento i-esimo
                 ;       R2 = elemento i-esimo
                 ;       R3 = R2 and 0b000000001111
                 ;       R4 = puntatore a "sixteen"
                 ;       R5 = numero di elementi di "sixteen"

                 mov     r0,#8
                 mov     r1,#array
                 mov     r4,#sixteen
                 mov     r5,#0

scan_loop        
                 cmp     r0,#0
                 beq     end_scan_loop
                 ldr     r2,[r1],#4
                 and     r3,r2,#0b1111

                 cmp     r3,#0
                 bne     not_div_by_16
                 ;       R2 e' divisibile per 16, copialo su sixteen
                 str     r2,[r4],#4
                 add     r5,r5,#1

not_div_by_16    
                 sub     r0,r0,#1
                 b       scan_loop

end_scan_loop    
                 ;       R4 = puntatore a "sixteen"
                 ;       R5 = numero di elementi di "sixteen"
                 ;       R0 = elemento i-esimo di sixteen
                 ;       R1 = massimo temporaneo
                 ;       R2 = minimo temporaneo
                 ;
                 mov     r4,#sixteen
                 ldr     r0,[r4],#4
                 mov     r1,r0
                 mov     r2,r0

scan_min_max     
                 cmp     r5,#1
                 beq     end_scan_min_max

                 ldr     r0,[r4],#4
                 cmp     r0,r1 ; elemento vs max temporaneo
                 ;       max temporaneo = elemento solo se, elemento(R0) > maxtemp(r1)
                 movgt   r1,r0

                 cmp     r0,r2 ; elemento vs min temporaneo
                 ;       min temporaneo = elemento, solo se elemento(R0) < mintemp(r2)
                 movlt   r2,r0

                 sub     r5,r5,#1
                 b       scan_min_max

end_scan_min_max 
                 ;       R1 = massimo
                 ;       R2 = minimo
                 add     r1,r1,r2 ; R1 = R1 + 2
                 lsr     r1,r1,#1 ; R1 = int(R1 / 2)
                 mov     r0,#media
                 str     r1,[r0]








