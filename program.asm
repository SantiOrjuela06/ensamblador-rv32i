addi x5, x0, 10     # x5 = contador = 10
addi x6, x0, 0      # x6 = suma = 0

loop:
    beq x5, x0, end     # si contador == 0 terminar

    add x6, x6, x5      # suma += contador
    addi x5, x5, -1     # contador--

    jal x0, loop        # volver al loop

end:
    addi x10, x6, 0     # resultado final en x10
    ebreak