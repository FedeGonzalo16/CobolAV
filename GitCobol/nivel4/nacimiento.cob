       IDENTIFICATION DIVISION.
       PROGRAM-ID. NACIMIENTO.

       DATA DIVISION.

       WORKING-STORAGE SECTION.
       01 EDAD PIC 9(2).
       01 ANIO-ACTUAL PIC 9(4) VALUE 2025.

       LINKAGE SECTION.
       01 ANIO PIC 9(4).

       PROCEDURE DIVISION USING ANIO.

           COMPUTE EDAD = ANIO-ACTUAL - ANIO
           
           DISPLAY "Tu edad es de ", EDAD, " anios".
       EXIT PROGRAM.