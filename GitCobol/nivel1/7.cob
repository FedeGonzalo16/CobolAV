       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO7.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.s
           01 NUM PIC 9(1) value 5.
           01 LISTA PIC 9(2) value 0.
           01 RESULT PIC 9(2).

       PROCEDURE DIVISION.

           DISPLAY "La tabla de 5 del x1 hasta x10 es: ".

           PERFORM  VARYING  LISTA FROM 1 BY 1 UNTIL LISTA > 10
               COMPUTE RESULT = NUM * LISTA
               DISPLAY NUM "x" LISTA "=" RESULT
           END-PERFORM. 

       STOP RUN.