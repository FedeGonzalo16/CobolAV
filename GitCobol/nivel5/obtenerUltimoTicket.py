import mysql.connector

conn = mysql.connector.connect(
    host="172.23.15.97", 
    user="root", 
    password="", 
    database="sistemacaja"
)
cursor = conn.cursor()
cursor.execute("SELECT id_ticket FROM ticket ORDER BY id_ticket DESC LIMIT 1")
res = cursor.fetchone()
if res:
    print(res[0])
cursor.close()
conn.close()
