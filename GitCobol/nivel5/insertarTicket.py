import sys
import mysql.connector

sin_iva = sys.argv[1]
con_iva = sys.argv[2]

conn = mysql.connector.connect(
    host="172.23.15.97", 
    user="root", 
    password="", 
    database="sistemacaja"
)
cursor = conn.cursor()

# Insertar nuevo ticket
cursor.execute(
    "INSERT INTO ticket (total_sin_iva, total_con_iva) VALUES (%s, %s)",
    (sin_iva, con_iva),
)
conn.commit()
print(f"Filas afectadas: {cursor.rowcount}")

# Mostrar resultados actuales
cursor.execute("SELECT id_ticket, fecha, total_sin_iva, total_con_iva FROM ticket")
rows = cursor.fetchall()

print("\n--- Tickets actuales ---")
for row in rows:
    print(f"ID: {row[0]} | Fecha: {row[1]} | Sin IVA: {row[2]} | Con IVA: {row[3]}")

cursor.close()
conn.close()


