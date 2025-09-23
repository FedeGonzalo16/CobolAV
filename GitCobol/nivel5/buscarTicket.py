import mysql.connector

def obtener_tickets():
    conn = mysql.connector.connect(
        host="172.23.15.97", 
        user="root", 
        password="", 
        database="sistemacaja"
    )
    cursor = conn.cursor()

    cursor.execute("SELECT id_ticket, fecha, total_sin_iva, total_con_iva FROM ticket")
    rows = cursor.fetchall()

    print("\n--- Tickets actuales ---")
    for row in rows:
        print(f"ID: {row[0]} | Fecha: {row[1]} | Sin IVA: {row[2]} | Con IVA: {row[3]}")

    cursor.close()
    conn.close()

if __name__ == "__main__":
    obtener_tickets()
