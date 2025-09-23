       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO4.
       
       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 NUMS PIC 9(2) value 0.

       PROCEDURE DIVISION.
       
           DISPLAY "Numeros en bucle".

           PERFORM VARYING NUMS FROM 1 BY 1 UNTIL NUMS > 10
               DISPLAY NUMS
           END-PERFORM.
           STOP RUN. 
