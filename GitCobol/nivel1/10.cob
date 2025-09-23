       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO10.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 NUM PIC 9(3).
           01 LISTA PIC 9(3) value 0.
           01 RESULT PIC 9(6) value 0.

       PROCEDURE DIVISION.

           DISPLAY "La tabla del ", NUM, " del x1 hasta x10 es: "
           ACCEPT NUM.

           PERFORM  VARYING  LISTA FROM 1 BY 1 UNTIL LISTA > 12
               COMPUTE RESULT = NUM * LISTA
               DISPLAY NUM "x" LISTA "=" RESULT
           END-PERFORM. 

           STOP RUN.
           