       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO1.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NOMBRE PIC X(15).

       PROCEDURE DIVISION.

       DISPLAY "Ingrese su nombre: ".
       ACCEPT NOMBRE.

       CALL 'SALUDO' USING NOMBRE.
       
       STOP RUN. 
       