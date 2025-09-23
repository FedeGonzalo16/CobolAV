       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO3.

       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 NUM-1 PIC 9(2).
           01 NUM-2 PIC 9(2).
           01 TOTAL-SUMA PIC 9(4).
           01 TOTAL-RESTA PIC 9(2).
           01 TOTAL-DIVISION PIC 9(2)V99.
           01 TOTAL-MULTI PIC 9(6).

       PROCEDURE DIVISION. 

           DISPLAY "Ingrese un numero: ".
           ACCEPT  NUM-1.
           
           DISPLAY "Ingrese otro numero: ".
           ACCEPT NUM-2.

           COMPUTE TOTAL-SUMA = NUM-1 + NUM-2.
           COMPUTE TOTAL-RESTA = NUM-1 - NUM-2.
           COMPUTE TOTAL-MULTI = NUM-1 * NUM-2.
           COMPUTE TOTAL-DIVISION = NUM-1 / NUM-2.
           
           DISPLAY "El resultado de suma es: ", TOTAL-SUMA.
           DISPLAY "El resultado de resta es: ", TOTAL-RESTA.
           DISPLAY "El resultado de multiplicacion es: ", TOTAL-MULTI.
           DISPLAY "El resultado de ndivisio es: ", TOTAL-DIVISION.
        STOP RUN.