import sys
import mysql.connector

if len(sys.argv) < 3:
    print("Uso: python3 agregarStock.py <producto> <valor>")
    sys.exit(1)

nombre = sys.argv[1]
valor = sys.argv[2]

conn = mysql.connector.connect(
    host="172.23.15.97",
    user="root",
    password="",
    database="sistemacaja"
)
cursor = conn.cursor()
query = "INSERT INTO stock (producto, valor) VALUES (%s, %s)"
cursor.execute(query, (nombre, valor))
conn.commit()
print(f"Producto agregado con ID: {cursor.lastrowid}")

cursor.execute("SELECT * FROM stock")
for row in cursor.fetchall():
    print(row)

cursor.close()
conn.close()
