# probar pseudoinstrucciones li, call y tail

main:
    li x5, 10          # x5 = 10
    li x6, 20          # x6 = 20

    call suma          # llamar funcion suma

    tail fin           # salto sin retorno

suma:
    add x7, x5, x6     # x7 = x5 + x6 = 30
    addi x10, x7, 0    # guardar resultado en x10
    jal x0, retorno    # volver manualmente

retorno:
    jal x0, fin

fin:
    ebreak