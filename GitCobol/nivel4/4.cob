       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO4.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NOTA1 PIC 9(3).
       01 NOTA2 PIC 9(3).
       01 NOTA3 PIC 9(3).
       01 RESULT PIC 9(4).

       PROCEDURE DIVISION.

       DISPLAY "Ingrese una nota: ".
       ACCEPT NOTA1.

       DISPLAY "Ingrese una nota: ".
       ACCEPT NOTA2.

       DISPLAY "Ingrese otra nota: ".
       ACCEPT NOTA3.

       CALL 'PROMEDIO' USING NOTA1, NOTA2, NOTA3, RESULT.
       
       STOP RUN. 
       