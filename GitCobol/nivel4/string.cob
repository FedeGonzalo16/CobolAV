       IDENTIFICATION DIVISION. 
       PROGRAM-ID. CLEANSTRING. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
       01 INPUT-STR PIC X(50) VALUE "##Hel@lo!! W*or%ld###". 
       01 OUTPUT-STR PIC X(50) VALUE SPACES. 
       01 I PIC 9(03). *indice lectura
       01 O PIC 9(03) VALUE 1. *indice escritura
       PROCEDURE DIVISION. 
           PERFORM VARYING I FROM 1 BY 1 UNTIL I > LENGTH OF *vaya de 1 a 1 hasta que no haya mas a leer
           INPUT-STR 
               EVALUATE TRUE *actua como un or, limpia si no es alfab,num o espacio
                   WHEN INPUT-STR(I:1) IS ALPHABETIC
                   WHEN INPUT-STR(I:1) IS NUMERIC 
                   WHEN INPUT-STR(I:1) = " " 
                       MOVE INPUT-STR(I:1) TO OUTPUT-STR(O:1)  *pasamos el caracter a la salida
                           ADD 1 TO O *contador, seguimos con el siguiente
               END-EVALUATE 
            END-PERFORM 
            DISPLAY "CLEAN STRING : " OUTPUT-STR 
            STOP RUN.