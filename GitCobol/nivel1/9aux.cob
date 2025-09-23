identification division.
       program-id. ej4.

       data division.
       working-storage section.

       01 i       pic 9(3) value 0.
       01 resto   pic 9(3) value 0.
       01 num     pic 9(3) value 0.
       01 numero  pic 9(5) value 0.

       procedure division.

           perform varying i from 1 by 1 until i > 100
               divide i by 2 giving num remainder resto
               if resto = 0 then
                   compute numero = numero + i
               end-if
           end-perform

           display "El resultado es: " 
           display numero

           stop run.