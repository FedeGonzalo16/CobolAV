       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO4.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 NOTA-1 PIC 9(2).
           01 NOTA-2 PIC 9(2).
           01 NOTA-3 PIC 9(3).
           01 PROM PIC 9(2).

       PROCEDURE DIVISION.
       
           DISPLAY "Ingrese una nota: ".
           ACCEPT  NOTA-1.
           
           DISPLAY "Ingrese otra nota: ".
           ACCEPT NOTA-2.

           DISPLAY "Ingrese otra nota: ".
           ACCEPT NOTA-3.

           COMPUTE PROM = NOTA-1 + NOTA-2 + NOTA-3 / 3

           DISPLAY "El promedio de tus notas es: ", PROM.

           STOP RUN.