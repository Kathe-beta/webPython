import mysql.connector
from mysql.connector import Error

try:
    connection = mysql.connector.connect(
        host="localhost",
        user="root",
        password="",  # Cambia si configuraste una contraseña
        database="lenguajesdos"
    )
    print("✅ Conexión exitosa a la base de datos")
    cursor = connection.cursor()
    cursor.execute("SELECT DATABASE();")
    db_name = cursor.fetchone()
    print(f"Base de datos conectada: {db_name[0]}")
    cursor.close()
    connection.close()
except Error as e:
    print(f"❌ Error de conexión: {e}")
    print("Posibles causas:")
    print("- Servidor no iniciado (verifica XAMPP)")
    print("- Contraseña incorrecta")
    print("- Base de datos 'lenguajesdos' no existe")