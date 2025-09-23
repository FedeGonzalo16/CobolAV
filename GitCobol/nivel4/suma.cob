       IDENTIFICATION DIVISION.
       PROGRAM-ID. SUMA.

       DATA DIVISION.
       LINKAGE SECTION.
       01 NUM1 PIC 9(4).
       01 NUM2 PIC 9(4).
       01 RES PIC 9(5).

       PROCEDURE DIVISION USING NUM1, NUM2, RES.
           COMPUTE RES = NUM1 + NUM2
           DISPLAY "El resultado de la suma de ", NUM1, "+", NUM2 "es: "
           DISPLAY RES
       EXIT PROGRAM.