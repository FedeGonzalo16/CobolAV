       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO2.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NUM1 PIC 9(4).
       01 NUM2 PIC 9(4).
       01 RES PIC 9(5).

       PROCEDURE DIVISION.

       DISPLAY "Suma de numeros en Subprograma ".

       DISPLAY "Ingrese un numero: "
       ACCEPT NUM1.

       DISPLAY "Ingrese otro numero: "
       ACCEPT NUM2.
       
       CALL 'SUMA' USING NUM1, NUM2, RES.
       
       STOP RUN. 
       