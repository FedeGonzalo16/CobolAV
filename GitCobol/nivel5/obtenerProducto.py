import sys
import mysql.connector

if len(sys.argv) < 2:
    print("Error: Falta el nombre del producto.")
    sys.exit(1)

nombre = sys.argv[1]

conn = mysql.connector.connect(
    host="172.23.15.97",
    user="root",
    password="",
    database="sistemacaja"
)
cursor = conn.cursor()
cursor.execute("SELECT id_stock, producto, valor FROM stock WHERE producto = %s", (nombre,))
res = cursor.fetchone()
if res:
    print(f"{res[0]},{res[1]},{res[2]}")
else:
    print("Producto no encontrado.")
cursor.close()
conn.close()

