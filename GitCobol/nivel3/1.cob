       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO1.
       
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ARCHIVO-ENTRADA ASSIGN TO "ej1.txt"
               ORGANIZATION IS LINE SEQUENTIAL.
       
       DATA DIVISION.
       FILE SECTION.

       FD ARCHIVO-ENTRADA.
       01 REGISTRO-ENTRADA.
           05 NOMBRE PIC X(30).

       WORKING-STORAGE SECTION.
       01 EOF             PIC X VALUE 'N'.
           88 FIN-ARCHIVO VALUE 'S'.

       PROCEDURE DIVISION.

           OPEN INPUT ARCHIVO-ENTRADA.
           PERFORM HASTA-FIN-ARCHIVO.
           CLOSE ARCHIVO-ENTRADA.
           STOP RUN.

       HASTA-FIN-ARCHIVO.
           PERFORM UNTIL FIN-ARCHIVO
               READ ARCHIVO-ENTRADA 
                   AT END 
                       SET FIN-ARCHIVO TO TRUE
                   NOT AT END 
                       DISPLAY "--------------------------------------"
                       DISPLAY "Nombre: ", NOMBRE
                       DISPLAY "--------------------------------------"
               END-READ
           END-PERFORM.
            
       
       