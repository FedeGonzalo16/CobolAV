import mysql.connector

conn = mysql.connector.connect(
    host="172.23.15.97",
    user="root",
    password="",
    database="sistemacaja"
)
cursor = conn.cursor()
cursor.execute("SELECT id_stock, producto, valor FROM stock")
for row in cursor.fetchall():
    print(",".join(str(col) for col in row))
cursor.close()
conn.close()
