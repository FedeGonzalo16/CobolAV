       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO2.
       
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.

           SELECT ARCHIVO-MSG ASSIGN TO "mensajes.txt"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.

       FILE SECTION.
           FD ARCHIVO-MSG.
           01 REGISTRO-MSG PIC X(30).

       WORKING-STORAGE SECTION.

           01 MSG PIC X(30).
       
       PROCEDURE DIVISION.

           DISPLAY "CARGA DE MENSAJE EN ARCHIVO".

           DISPLAY "Ingrese un mensaje a continuacion: ".
           ACCEPT MSG.

           OPEN OUTPUT ARCHIVO-MSG.
           MOVE MSG TO REGISTRO-MSG.
           WRITE REGISTRO-MSG.
           CLOSE ARCHIVO-MSG.

           DISPLAY "Ahora ingrese otro mensaje: "
           ACCEPT MSG.

           OPEN EXTEND ARCHIVO-MSG.
           MOVE MSG TO REGISTRO-MSG.
           WRITE REGISTRO-MSG.
           CLOSE ARCHIVO-MSG.

           DISPLAY "MENSAJE CARGADO".
       
       STOP RUN.
