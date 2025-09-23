       IDENTIFICATION DIVISION.
       PROGRAM-ID. SISTEMACAJA.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.

       DATA DIVISION.

       WORKING-STORAGE SECTION.
       01 OPTION PIC 9(1) VALUE 0.

       PROCEDURE DIVISION.

       PERFORM LIMPIAR-PANTALLA

       DISPLAY "Ingrese una accion a realizar: ".
       DISPLAY "1 = Administracion Stock | 2 = Generacion Ticket"
       ACCEPT OPTION

       EVALUATE OPTION
           WHEN 1
               DISPLAY 'Ingresando al Sistema de Stock'
               CALL 'SISTEMA-STOCK'
           WHEN 2
               DISPLAY "Ingresando al sistema de generacion de Ticket"
               CALL 'SISTEMA-TICKET'
           WHEN OTHER
               DISPLAY 'Opcion Invalida.'
       END-EVALUATE

       STOP RUN.

       LIMPIAR-PANTALLA.
           CALL 'SYSTEM' USING "clear".
           EXIT.

