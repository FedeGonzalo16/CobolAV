       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO11.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 NUM1 PIC 9(4).
           01 NUM2 PIC 9(4).
           01 NUM3 PIC 9(4).

       PROCEDURE DIVISION.

           DISPLAY "Mayor de 3 numeros: "

           DISPLAY "Ingrese un primer numero: "
           ACCEPT NUM1.

           DISPLAY "Ingrese un segundo numero: "
           ACCEPT NUM2.

           DISPLAY "Ingrese un tercer numero: "
           ACCEPT NUM3.

           IF NUM1 > NUM2 AND NUM1 > NUM3 then
               DISPLAY "El numero ", NUM1, "es el mayor"
           ELSE
               IF NUM2 > NUM1 AND NUM2 > NUM3 then
                   DISPLAY "El numero ", NUM2, "es el mayor"
               ELSE
                   DISPLAY "El numero ", NUM3, "es el mayor"
               END-IF
            END-IF.

           STOP RUN.