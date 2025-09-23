       IDENTIFICATION DIVISION.
       PROGRAM-ID. SISTEMA-TICKET.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ARCHIVO-RESPUESTA ASSIGN TO "/tmp/resultados.txt"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.

       FD ARCHIVO-RESPUESTA.
       01 REG-OUT PIC X(255).

       WORKING-STORAGE SECTION.
       01 OPCION           PIC 9.
       01 TOTAL-SIN-IVA    PIC 9(5)V99.
       01 TOTAL-CON-IVA    PIC 9(5)V99.
       01 ID-TICKET        PIC 9(5).
       01 ID-STOCK         PIC 9(5).
       01 CANTIDAD         PIC 9(5).
       01 VALOR-UNITARIO   PIC 9(5)V99.
       01 COMANDO          PIC X(512).
       01 TERMINAR         PIC X VALUE "N".

       PROCEDURE DIVISION.

           PERFORM UNTIL TERMINAR = "S"
               DISPLAY "==========================="
               DISPLAY "     MENU SISTEMA TICKET"
               DISPLAY "==========================="
               DISPLAY "1 - Ver tickets"
               DISPLAY "2 - Insertar ticket"
               DISPLAY "3 - Insertar detalle"
               DISPLAY "0 - Salir"
               DISPLAY "Seleccione una opción:"
               ACCEPT OPCION

               EVALUATE OPCION
                   WHEN 1
                       MOVE SPACES TO COMANDO
                       STRING
                           "python3 buscarTicket.py > /tmp/resultados.txt"
                           INTO COMANDO
                       END-STRING
                       CALL "SYSTEM" USING COMANDO
                       PERFORM MOSTRAR-RESPUESTA

                   WHEN 2
                       DISPLAY "Ingrese total sin IVA:"
                       ACCEPT TOTAL-SIN-IVA
                       DISPLAY "Ingrese total con IVA:"
                       ACCEPT TOTAL-CON-IVA
                       MOVE SPACES TO COMANDO
                       STRING
                           "python3 insertarTicket.py "
                           TOTAL-SIN-IVA DELIMITED BY SIZE
                           " " DELIMITED BY SIZE
                           TOTAL-CON-IVA DELIMITED BY SIZE
                           " > /tmp/resultados.txt" DELIMITED BY SIZE
                           INTO COMANDO
                       END-STRING
                       CALL "SYSTEM" USING COMANDO
                       PERFORM MOSTRAR-RESPUESTA

                   WHEN 3
                       DISPLAY "Ingrese ID ticket:"
                       ACCEPT ID-TICKET
                       DISPLAY "Ingrese ID stock:"
                       ACCEPT ID-STOCK
                       DISPLAY "Ingrese cantidad:"
                       ACCEPT CANTIDAD
                       DISPLAY "Ingrese valor unitario:"
                       ACCEPT VALOR-UNITARIO
                       MOVE SPACES TO COMANDO
                       STRING
                           "python3 insertarDetalle.py "
                           ID-TICKET DELIMITED BY SIZE
                           " " DELIMITED BY SIZE
                           ID-STOCK DELIMITED BY SIZE
                           " " DELIMITED BY SIZE
                           CANTIDAD DELIMITED BY SIZE
                           " " DELIMITED BY SIZE
                           VALOR-UNITARIO DELIMITED BY SIZE
                           " > /tmp/resultados.txt" DELIMITED BY SIZE
                           INTO COMANDO
                       END-STRING
                       CALL "SYSTEM" USING COMANDO
                       PERFORM MOSTRAR-RESPUESTA

                   WHEN 0
                       MOVE "S" TO TERMINAR
                       DISPLAY "Saliendo del sistema..."

                   WHEN OTHER
                       DISPLAY "Opción inválida. Intente nuevamente."
               END-EVALUATE
           END-PERFORM

           STOP RUN.

       MOSTRAR-RESPUESTA.
           OPEN INPUT ARCHIVO-RESPUESTA
           PERFORM UNTIL 1 = 2
               READ ARCHIVO-RESPUESTA
                   AT END EXIT PERFORM
                   NOT AT END DISPLAY REG-OUT
               END-READ
           END-PERFORM
           CLOSE ARCHIVO-RESPUESTA
           EXIT.
