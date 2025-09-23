       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO5.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 FECHA-NACIMIENTO PIC 9(8).
       01 ANIO PIC 9(4).

       PROCEDURE DIVISION.

       DISPLAY "Llamada de multiples subprogramas ".

       CALL 'SALUDO'.

       DISPLAY "Ingrese su fecha de nacimiento: ".
       ACCEPT ANIO.

       CALL 'NACIMIENTO' USING ANIO.

       CALL 'FECHA'
       
       STOP RUN. 