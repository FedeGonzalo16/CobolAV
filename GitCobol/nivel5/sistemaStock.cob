       IDENTIFICATION DIVISION.
       PROGRAM-ID. SISTEMA-STOCK.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ARCHIVO-RESPUESTA ASSIGN TO "/tmp/resultados.txt"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD ARCHIVO-RESPUESTA.
       01 REG-OUT PIC X(255).

       WORKING-STORAGE SECTION.
       01 OPTION PIC 9(1) VALUE 0.
       01 OPCION-MODIFICAR PIC 9(1) VALUE 0.
       01 EOF PIC X VALUE 'N'.
       01 TERMINAR PIC X VALUE 'N'.

       01 ID-BUSCADO PIC 9(4).
       01 NOMBRE-MODIFICADO PIC X(20).
       01 PRECIO-MODIFICADO PIC 9(6).

       01 NUEVO-ID PIC 9(4).
       01 NUEVO-NOMBRE PIC X(20).
       01 NUEVO-PRECIO PIC 9(6).

       01 NOMBRE-BUSCAR PIC X(20).

       01 SQL-CONSULTA PIC X(255).
       01 COMANDO          PIC X(255).
       01 ID-PRODUCTO      PIC X(10).
       01 NOMBRE-PRODUCTO  PIC X(50).
       01 PRECIO-PRODUCTO  PIC X(10).

       PROCEDURE DIVISION.

           PERFORM HASTA-SALIR
           STOP RUN.

       HASTA-SALIR.
           PERFORM UNTIL TERMINAR = 'S'
               DISPLAY "------------------------------"
               DISPLAY " MENU PRINCIPAL - SISTEMA STOCK"
               DISPLAY "------------------------------"
               DISPLAY "1 - Leer Stock"
               DISPLAY "2 - Agregar Producto"
               DISPLAY "3 - Buscar Producto por Nombre"
               DISPLAY "4 - Obtener Todos los Productos"
               DISPLAY "0 - Salir"
               DISPLAY "Seleccione una opcion: "
               ACCEPT OPTION

               EVALUATE OPTION
                   WHEN 1
                       PERFORM LEER-STOCK
                   WHEN 2
                       PERFORM AGREGAR-PRODUCTO
                   WHEN 3
                       PERFORM BUSCAR-PRODUCTO
                   WHEN 4
                       PERFORM OBTENER-PRODUCTOS
                   WHEN 0
                       MOVE 'S' TO TERMINAR
                   WHEN OTHER
                       DISPLAY "Opcion Invalida."
               END-EVALUATE
           END-PERFORM.
           STOP RUN.

       LEER-STOCK.
           STRING
               "python3 consultaLeerStock.py > "
               "/tmp/resultados.txt"
               INTO COMANDO
           END-STRING

           PERFORM EJECUTAR-SQL

           OPEN INPUT ARCHIVO-RESPUESTA
           MOVE 'N' TO EOF
           PERFORM UNTIL EOF = 'S'
               READ ARCHIVO-RESPUESTA
                   AT END
                       MOVE 'S' TO EOF
                   NOT AT END
                       DISPLAY "Registro: " REG-OUT
               END-READ
           END-PERFORM
           CLOSE ARCHIVO-RESPUESTA
           EXIT.

       AGREGAR-PRODUCTO.
           DISPLAY "Ingrese el nombre del producto (una sola palabra, sin espacios): "
           ACCEPT NOMBRE-PRODUCTO
           DISPLAY "Ingrese el valor del producto: "
           ACCEPT PRECIO-PRODUCTO

           MOVE SPACES TO COMANDO
           STRING
               "python3 agregarStock.py " DELIMITED BY SIZE
               NOMBRE-PRODUCTO DELIMITED BY SPACE
               " " DELIMITED BY SIZE
               PRECIO-PRODUCTO DELIMITED BY SPACE
               " > /tmp/resultados.txt" DELIMITED BY SIZE
               INTO COMANDO
           END-STRING

           DISPLAY "Comando ejecutado: " COMANDO

           CALL "SYSTEM" USING COMANDO

           OPEN INPUT ARCHIVO-RESPUESTA
           READ ARCHIVO-RESPUESTA
               AT END
                   DISPLAY "No se obtuvo respuesta del script."
               NOT AT END
                   DISPLAY "Respuesta: " REG-OUT
           END-READ
           CLOSE ARCHIVO-RESPUESTA
           EXIT.


       BUSCAR-PRODUCTO.
           DISPLAY "Ingrese nombre de producto a buscar: "
           ACCEPT NOMBRE-BUSCAR

           IF NOMBRE-BUSCAR = SPACES
            DISPLAY "Debe ingresar un nombre válido."
            EXIT PARAGRAPH
           END-IF

           MOVE SPACES TO SQL-CONSULTA
           STRING
            "python3 obtenerProducto.py " DELIMITED BY SIZE
            NOMBRE-BUSCAR DELIMITED BY SPACE
            INTO SQL-CONSULTA
           END-STRING

           DISPLAY "Consulta SQL: " SQL-CONSULTA

           CALL "SYSTEM" USING SQL-CONSULTA

           OPEN INPUT ARCHIVO-RESPUESTA
           MOVE 'N' TO EOF
           PERFORM UNTIL EOF = 'S'
            READ ARCHIVO-RESPUESTA
                AT END
                    MOVE 'S' TO EOF
                NOT AT END
                    DISPLAY "Producto encontrado: " REG-OUT
            END-READ
           END-PERFORM
           CLOSE ARCHIVO-RESPUESTA
           EXIT.

       OBTENER-PRODUCTOS.
           STRING
            "python3 obtenerProductos.py > /tmp/resultados.txt"
            INTO COMANDO
           END-STRING

           CALL "SYSTEM" USING COMANDO

           OPEN INPUT ARCHIVO-RESPUESTA
           MOVE 'N' TO EOF
           PERFORM UNTIL EOF = 'S'
               READ ARCHIVO-RESPUESTA
                   AT END
                       MOVE 'S' TO EOF
                   NOT AT END
                       DISPLAY "Producto: " REG-OUT
               END-READ
           END-PERFORM
           CLOSE ARCHIVO-RESPUESTA
           EXIT.

       EJECUTAR-SQL.
           CALL "SYSTEM" USING COMANDO
           EXIT.

