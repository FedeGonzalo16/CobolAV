       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO1.
       
       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       
           01 NOTA PIC 9(2).

       PROCEDURE DIVISION.
           
           DISPLAY "Calificacion de Rendimiento".

           DISPLAY "Ingrese su nota: ".
           ACCEPT NOTA.

           EVALUATE NOTA
               WHEN 9 THRU 10 DISPLAY "Excelente"
               WHEN 7 THRU 8 DISPLAY "Muy Bien"
               WHEN 4 THRU 6 DISPLAY "Aprobado"
               WHEN 0 THRU 3 DISPLAY "Reprobado"
            END-EVALUATE.

           STOP RUN.