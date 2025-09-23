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
           01 REGISTRO PIC X(30). *> leer toda la línea
            
       WORKING-STORAGE SECTION.
           01 NUMERO PIC 9(3).
           01 NOMBRE PIC X(10).
           01 VALOR PIC 9(4).

           01 NUMPRINT PIC 9(3).
           01 VALORPRINT PIC 9(4).
           
           01 BANDERA-FIN PIC X VALUE 'N'.
               88 FIN-ARCHIVO VALUE 'S'.

       PROCEDURE DIVISION.

           DISPLAY "FILTRAR POR CONDICION ".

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
                       PERFORM PARSEAR-LINEA
                       IF VALOR > 1000
                           DISPLAY "El objeto ", NOMBRE," vale ", VALOR
                       END-IF
               END-READ
           END-PERFORM.

        PARSEAR-LINEA.
           UNSTRING REGISTRO
               DELIMITED BY SPACE
               INTO NUMERO, NOMBRE, VALOR.

        MOVE NUMERO TO NUMPRINT
        MOVE VALOR TO VALORPRINT.