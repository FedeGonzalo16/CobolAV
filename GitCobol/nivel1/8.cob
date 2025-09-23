       IDENTIFICATION DIVISION.
       PROGRAM-ID. EJERCICIO8.
       
       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.

           01 EDAD PIC 9(2).

       PROCEDURE DIVISION.
           
           DISPLAY "Clasificacion de edades: ".

           DISPLAY "Ingrese su edad: ".
           ACCEPT EDAD
.
           EVALUATE EDAD
               WHEN 0 THRU 2 DISPLAY "Tu edad de vida es de ", 
                                       EDAD, 
                                       " sos un bebe"
               WHEN 3 THRU 12 DISPLAY "Tu edad de vida es de ", 
                                       EDAD, 
                                       " sos un ninio"
               WHEN 13 THRU 17 DISPLAY "Tu edad de vida es de ", 
                                       EDAD, 
                                       " sos un adolescente"
               WHEN 18 THRU 64 DISPLAY "Tu edad de vida es de ", 
                                       EDAD, 
                                       " sos un adolescente"
               WHEN 65 THRU 99 DISPLAY "Tu edad de vida es de ", 
                                       EDAD, 
                                       " sos un adolescente mayor"        
            END-EVALUATE.

           STOP RUN.