       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO2.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  OPC        PIC 9(1).
       01  NUM1       PIC 9(2).
       01  NUM2       PIC 9(2).
       01  RES        PIC S9(4).
       01  WS-OP-SIGN PIC X VALUE SPACE.

       PROCEDURE DIVISION.
           DISPLAY "Ingrese una accion a realizar: ".
           DISPLAY "1: SUMAR".
           DISPLAY "2: RESTAR".
           DISPLAY "3: SALIR".
           ACCEPT OPC.

           EVALUATE OPC
             WHEN 1
                MOVE "+" TO WS-OP-SIGN
                DISPLAY "Ingrese un primer numero a calcular: ".
                ACCEPT NUM1
                DISPLAY "Ingrese un segundo numero a calcular: ".
                ACCEPT NUM2
                IF NUM1 IS NUMERIC AND NUM2 IS NUMERIC
                   COMPUTE RES = NUM1 + NUM2
                   DISPLAY "El resultado de " NUM1 WS-OP-SIGN NUM2 "=" RES
                ELSE
                   DISPLAY "Entrada no numerica."
                END-IF
             WHEN 2
                MOVE "-" TO WS-OP-SIGN
                DISPLAY "Ingrese un primer numero a calcular: ".
                ACCEPT NUM1
                DISPLAY "Ingrese un segundo numero a calcular: ".
                ACCEPT NUM2
                IF NUM1 IS NUMERIC AND NUM2 IS NUMERIC
                   COMPUTE RES = NUM1 - NUM2
                   DISPLAY "El resultado de " NUM1 WS-OP-SIGN NUM2 "=" RES
                ELSE
                   DISPLAY "Entrada no numerica."
                END-IF
             WHEN 3
                DISPLAY "Salir"
             WHEN OTHER
                DISPLAY "Opcion invalida"
           END-EVALUATE.
           STOP RUN.

