       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO1.
       
       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
           
           01 EDAD PIC 9(2).

       PROCEDURE DIVISION.

           DISPLAY "Verificar Edad".
       
           DISPLAY "Ingrese su edad: ".
           ACCEPT EDAD.

           IF EDAD <= 18 THEN 
               DISPLAY "Eres menor de edad".
           ELSE
               DISPLAY "Eres mayor de edad".

           STOP RUN.