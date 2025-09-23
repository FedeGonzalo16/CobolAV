       IDENTIFICATION DIVISION.
       PROGRAM-ID. PAR.

       DATA DIVISION.
       LINKAGE SECTION.
       01 NUM PIC 9(4).
       01 RESULT PIC 9(4).

       PROCEDURE DIVISION USING NUM, RESULT.
           
           COMPUTE RESULT = FUNCTION MOD(NUM, 2). 

           IF RESULT = 0 then
               DISPLAY "El resultado es PAR ", NUM
           ELSE
                DISPLAY "El resultado es IMPAR ", NUM
           END-IF

       EXIT PROGRAM.
