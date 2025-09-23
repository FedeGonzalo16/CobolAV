       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO6.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 BASE PIC 9(2).
           01 ALT PIC 9(2).
           01 RESULT PIC 9(3).

       PROCEDURE DIVISION.
           DISPLAY "Calcular Area de Rectangulo: ".

           DISPLAY "Ingrese la base a calcular: ".
           ACCEPT BASE.

           DISPLAY "Ingrese la altura a calcular: ".
           ACCEPT ALT.

           COMPUTE RESULT = BASE * ALT.

           DISPLAY "El resultado es: ", RESULT.
           
       STOP RUN.
