import sys
import mysql.connector

# Argumentos: id_ticket id_stock cantidad valor_unitario
id_ticket = sys.argv[1]
id_stock = sys.argv[2]
cantidad = sys.argv[3]
valor_unitario = sys.argv[4]

# Conexión a la base de datos
conn = mysql.connector.connect(
    host="172.23.15.97",
    user="root",
    password="",
    database="sistemacaja"
)

cursor = conn.cursor()

# Insertar detalle
query = """
INSERT INTO ticket_detalle (id_ticket, id_stock, cantidad, valor_unitario)
VALUES (%s, %s, %s, %s)
"""
cursor.execute(query, (id_ticket, id_stock, cantidad, valor_unitario))
conn.commit()

# Mostrar resultado
print(f"Filas afectadas: {cursor.rowcount}")
print(f"ID detalle generado: {cursor.lastrowid}")

# Cerrar conexión
cursor.close()
conn.close()
