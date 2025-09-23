       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO3.
       
       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.

           01 NUM1 PIC 9(2).
           01 NUM2 PIC 9(2).

       PROCEDURE DIVISION.

           DISPLAY "Determinacion de mayor numero"

           DISPLAY "Ingrese un primer numero: "
           ACCEPT NUM1.

           DISPLAY "Ingrese un segundo numero: "
           ACCEPT NUM2.
       
           IF NUM1 = NUM2 THEN
               DISPLAY  NUM1 "y" NUM2 "son iguales"
           ELSE
               IF NUM1 > NUM2 THEN
                   DISPLAY NUM1 "es mayor que" NUM2
               ELSE 
                   DISPLAY NUM2 "es mayor que" NUM1
                END-IF
           END-IF.

           STOP RUN.