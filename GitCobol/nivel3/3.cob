       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO3.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.

           SELECT ARCHIVO-3 ASSIGN TO "ejercicio3.txt"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA  DIVISION.

       FILE SECTION.

           FD ARCHIVO-3. 
           01 REGISTRO.
               05 NOMBRE PIC X(30).
               05 EDAD PIC 9(2).
               05 SUELDO PIC 9(7).

       WORKING-STORAGE SECTION.
          
           01 RES PIC 9(7) VALUE 0.
           01 CALC PIC 9(7) VALUE 0.
           
           01 BANDERA-FIN PIC X VALUE 'N'.
               88 FIN-ARCHIVO VALUE 'S'.

       PROCEDURE DIVISION.

           DISPLAY "CALCULO DE SUELDOS".

           OPEN INPUT ARCHIVO-3.
           PERFORM HASTA-FIN-ARCHIVO.
           CLOSE ARCHIVO-3.
           STOP RUN.

       HASTA-FIN-ARCHIVO.
           PERFORM UNTIL FIN-ARCHIVO
               READ ARCHIVO-3
                   AT END
                       SET FIN-ARCHIVO TO TRUE
                   NOT AT END
                       COMPUTE CALC = SUELDO * 13 / 100
                       COMPUTE RES = SUELDO - CALC
                       DISPLAY "El sueldo de ", NOMBRE, " es de ", RES |
               END-READ
           END-PERFORM.



       

       