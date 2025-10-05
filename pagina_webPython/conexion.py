import mysql.connector
from mysql.connector import Error

def create_connection():
    connection = None
    try:
        connection = mysql.connector.connect(
            host="localhost",
            user="root",
            password="",  # Correcto según la prueba
            database="lenguajesdos",
            port=3306  # Puerto por defecto, confirmado
        )
        print("✅ Conexión a la base de datos exitosa")
    except Error as e:
        print(f"❌ Error al conectar: {e}")
        raise Exception(f"Error de conexión a la base de datos: {e}")
    return connection