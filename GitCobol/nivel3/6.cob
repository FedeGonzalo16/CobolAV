       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO5.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.

           SELECT ARCHIVO-5 ASSIGN TO "ejercicio5.txt"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA  DIVISION.

       FILE SECTION.

           FD ARCHIVO-5. 
           01 REGISTRO.
               05 NOMBRE PIC X(30).
               05 EDAD PIC 9(2).
               05 SUELDO PIC 9(7).

       WORKING-STORAGE SECTION.

        77 CONTADOR PIC 9(4) VALUE 0.
           
           01 BANDERA-FIN PIC X VALUE 'N'.
               88 FIN-ARCHIVO VALUE 'S'.

       PROCEDURE DIVISION.

           DISPLAY "CONTADOR DE LINEAS ".

           OPEN INPUT ARCHIVO-5.
           PERFORM HASTA-FIN-ARCHIVO.
           CLOSE ARCHIVO-5.
           STOP RUN.

       HASTA-FIN-ARCHIVO.
           PERFORM UNTIL FIN-ARCHIVO
               READ ARCHIVO-5
                   AT END
                       SET FIN-ARCHIVO TO TRUE
                   NOT AT END
                       ADD 1 TO CONTADOR
                       DISPLAY "La cantidad de lineas es:  ", CONTADOR
               END-READ
           END-PERFORM.



       

       