                     ;
                     ;       Compito A del 31/01/2023
                     ;
array                dcd     3,10,25,32,44,99,12,30
                     ;       lunghezza 8
even                 fill    8*4
odd                  fill    8*4

max                  fill    4
min                  fill    4

                     ;       R0 = numero di elementi
                     ;       R1 = puntatore all' elemento i-esimo
                     ;       R2 = elemento i-esimo
                     ;       R3 = risultato di "R2 and 1"
                     ;       R4 = puntatore al vettore even
                     ;       R5 = puntatore al vettore odd
                     ;       R6 = numero di elementi copiati su "even"
                     ;       R7 = numero di elementi copiati su "odd"

                     mov     r0,#8
                     mov     r1,#array
                     mov     r4,#even
                     mov     r5,#odd
                     mov     r6,#0
                     mov     r7,#0

scan_array           
                     cmp     r0,#0
                     beq     end_scan_array
                     ldr     r2,[r1],#4

                     and     r3,r2,#1
                     cmp     r3,#0
                     beq     numero_pari
                     ;       il numero e' dispari
                     ;       memorizzalo su "odd"
                     str     r2,[r5],#4
                     add     r7,r7,#1

                     b       next
numero_pari          
                     ;       il numero e' pari
                     ;       memorizzalo su "even"
                     str     r2,[r4],#4
                     add     r6,r6,#1
next                 
                     sub     r0,r0,#1
                     b       scan_array
end_scan_array       
                     cmp     r6,r7
                     bgt     even_longer_than_odd
                     ;       odd e' piu' lungo di even, devo calcolare il min e max su "odd"
                     mov     r0,r7
                     mov     r1,#odd
                     b       calc_max_min

even_longer_than_odd 
                     ;       even e' piu' lungo di odd, devo calcolare il min e max su "even"
                     mov     r0,r6
                     mov     r1,#even

                     ;       Calcolo del min e max di "even" o "odd"
                     ;       R0 = numero di elementi
                     ;       R1 = puntatore all'elemento i-esimo
calc_max_min         
                     ;       R2 = elemento i-esimo
                     ;       R3 = massimo temporaneo
                     ;       R4 = minimo temporaneo
                     ldr     r2,[r1],#4
                     mov     r3,r2
                     mov     r4,r2

calc_max_min_loop    
                     cmp     r0,#1
                     beq     end_max_min_loop
                     ldr     r2,[r1],#4

                     cmp     r2,r3 ; elemento vs max temporaneo
                     ble     skip_max
                     mov     r3,r2 ; max temporaneo = elemento
skip_max             
                     cmp     r2,r4 ; elemento vs min temporaneo
                     bge     skip_min
                     mov     r4,r2 ; min temporaneo = elemento
skip_min             
                     sub     r0,r0,#1
                     b       calc_max_min_loop


end_max_min_loop     
                     mov     r0,#max
                     str     r3,[r0]
                     mov     r0,#min
                     str     r4,[r0]


