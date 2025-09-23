       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO6.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 NUM PIC 9(2).
           01 RESULT PIC 9(4).

       PROCEDURE DIVISION.

           DISPLAY "Ingrese un num a calcular si es par o impar: ".
           ACCEPT NUM.

           COMPUTE RESULT = FUNCTION MOD(NUM, 2). 

           IF RESULT = 0 then
               DISPLAY "El resultado es PAR ".
           ELSE
                DISPLAY "El resultado es IMPAR ".
    
           STOP RUN.