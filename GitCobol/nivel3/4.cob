       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO4.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.

           SELECT ARCHIVO-3 ASSIGN TO "ejercicio3.txt"
               ORGANIZATION IS LINE SEQUENTIAL.

           SELECT ARCHIVO-COPIA ASSIGN TO "archivoCopia.txt"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.

       FILE SECTION.

       FD ARCHIVO-3. 
       01 REGISTRO.
           05 NOMBRE PIC X(30).
           05 EDAD   PIC 9(2).
           05 SUELDO PIC 9(7).

       FD ARCHIVO-COPIA.
       01 REGISTRO-COPIA.
           05 NOMBRE-COPIA PIC X(30).
           05 EDAD-COPIA   PIC 9(2).
           05 SUELDO-COPIA PIC 9(7).

       WORKING-STORAGE SECTION.
       77 CONTADOR     PIC 9(4) VALUE 0.
       77 I            PIC 9(4) VALUE 0.
       77 J            PIC 9(4) VALUE 0.
       77 EOF          PIC X VALUE 'N'.
           88 FIN-ARCHIVO VALUE 'S' WHEN SET TO FALSE IS 'N'.


       PROCEDURE DIVISION.

           DISPLAY "COPIAR ARCHIVO LÍNEA POR LÍNEA AL REVÉS".

           PERFORM CONTAR-REGISTROS.

           IF CONTADOR = 0
               DISPLAY "El archivo de entrada está vacío."
               STOP RUN
           END-IF

           OPEN OUTPUT ARCHIVO-COPIA.

           PERFORM VARYING I FROM CONTADOR BY -1 UNTIL I = 0
               PERFORM LEER-REGISTROS
           END-PERFORM.

           CLOSE ARCHIVO-COPIA.

           DISPLAY "COPIA FINALIZADA CORRECTAMENTE.".

           STOP RUN.

       CONTAR-REGISTROS.
           OPEN INPUT ARCHIVO-3.
           SET FIN-ARCHIVO TO FALSE
           PERFORM UNTIL FIN-ARCHIVO
               READ ARCHIVO-3
                   AT END
                       SET FIN-ARCHIVO TO TRUE
                   NOT AT END
                       ADD 1 TO CONTADOR
               END-READ
           END-PERFORM.
           CLOSE ARCHIVO-3.

       LEER-REGISTROS.
           OPEN INPUT ARCHIVO-3.
           MOVE 0 TO J
           PERFORM UNTIL J = I
               READ ARCHIVO-3
                   AT END
                       EXIT PERFORM 
                   NOT AT END 
                       ADD 1 TO J 
               END-READ
           END-PERFORM

           MOVE NOMBRE TO NOMBRE-COPIA
           MOVE EDAD   TO EDAD-COPIA
           MOVE SUELDO TO SUELDO-COPIA
           WRITE REGISTRO-COPIA

           DISPLAY "COPIADO: " NOMBRE-COPIA " " EDAD-COPIA " " SUELDO-COPIA

           CLOSE ARCHIVO-3.

       


