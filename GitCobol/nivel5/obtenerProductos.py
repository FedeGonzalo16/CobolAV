import mysql.connector

conn = mysql.connector.connect(
    host="172.23.15.97",
    user="root",
    password="",
    database="sistemacaja"
)
cursor = conn.cursor()
cursor.execute("SELECT * FROM stock")
resultados = cursor.fetchall()

for fila in resultados:
    print(",".join(str(campo) for campo in fila))

cursor.close()
conn.close()
