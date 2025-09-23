              IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO5.
       
       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 NUMS PIC 9(2) value 0.
           01 RES PIC 9(2) value 0.

       PROCEDURE DIVISION.
       
           DISPLAY "Suma primeros 10 decimales".

           PERFORM VARYING NUMS FROM 1 BY 1 UNTIL NUMS > 10
               COMPUTE RES = RES + NUMS
               DISPLAY RES
           END-PERFORM.
           STOP RUN. 
