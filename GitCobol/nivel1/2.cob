       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO2.

       ENVIRONMENT DIVISION.
       *>esto es un comentario
       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 NOMBRE-USUARIO PIC X(15).

       PROCEDURE DIVISION.
           
           DISPLAY "Ingrese su nombre de usuario: ".
           ACCEPT NOMBRE-USUARIO.
           
           DISPLAY "El nombre de usuario es: ", NOMBRE-USUARIO.
       STOP RUN.
