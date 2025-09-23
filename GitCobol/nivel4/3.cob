       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO3.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NUM PIC 9(3).
       01 RESULT PIC 9(4).

       PROCEDURE DIVISION.

       DISPLAY "Ingrese un numero: ".
       ACCEPT NUM.

       CALL 'PAR' USING NUM, RESULT.
       
       STOP RUN. 
       