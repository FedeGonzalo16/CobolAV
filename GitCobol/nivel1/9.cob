       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO9.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION. 
           01 NUMS PIC 9(3) VALUE 0.
           01 RES  PIC 9(4) VALUE 0.

       PROCEDURE DIVISION.

           DISPLAY "Suma de pares del 1 al 100.".

           PERFORM VARYING NUMS FROM 2 BY 2 UNTIL NUMS > 100
               COMPUTE RES = RES + NUMS
           END-PERFORM.
           DISPLAY "La suma es: ", RES.

           STOP RUN.


        
        