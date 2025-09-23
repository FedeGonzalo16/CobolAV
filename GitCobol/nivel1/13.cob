       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO13.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION. 
           01 NUMS PIC 9(3) VALUE 0.
           01 RES  PIC 9(4) VALUE 0.

       PROCEDURE DIVISION.

           DISPLAY "Multiplos de 5 ".

           PERFORM VARYING NUMS FROM 1 BY 1 UNTIL NUMS > 100

               COMPUTE RES = FUNCTION MOD(NUMS, 5)

               IF  RES = 0 THEN
                   DISPLAY NUMS
               END-IF
           END-PERFORM.

           STOP RUN.
