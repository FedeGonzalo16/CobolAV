import mysql.connector
import sys

def obtener_ip_windows():
    return  "172.23.15.97"

if len(sys.argv) < 2:
    print("ERROR: Debes pasar una consulta SQL como argumento.")
    sys.exit(1)

consulta_sql = sys.argv[1]

host_ip = obtener_ip_windows()
usuario = "root"
password = ""
base_de_datos = "sistemacaja"

try:
    conn = mysql.connector.connect(
        host=host_ip,
        user=usuario,
        password=password,
        database=base_de_datos
    )
    cursor = conn.cursor()

    cursor.execute(consulta_sql)

    print(f"Consulta recibida: {consulta_sql}")

    if consulta_sql.strip().lower().startswith("select"):
        resultados = cursor.fetchall()
        with open("/mnt/c/Users/Curso Tarde 008/Desktop/resultados.txt", "w") as f:
            for fila in resultados:
                f.write(",".join(str(col) for col in fila) + "\n")
    else:
        conn.commit()
        with open("/mnt/c/Users/Curso Tarde 008/Desktop/resultados.txt", "w") as f:
            f.write(f"Filas afectadas: {cursor.rowcount}\n")

    cursor.close()
    conn.close()

except mysql.connector.Error as err:
   with open("/mnt/c/Users/Curso Tarde 008/Desktop/resultados.txt", "w") as f:
        f.write(f"ERROR: {err}\n")
sys.exit(1)

