import mysql.connector
from mysql.connector import Error



from viajes_aventura.configuracion.config import obtener_configuracion_bd

def obtener_conexion():
    configuracion_bd = obtener_configuracion_bd()

    try:
        conexion_bd = mysql.connector.connect(**configuracion_bd,
                                              autocommit=False,
                                              connection_timeout=5)
    except Error:
        raise RuntimeError(
            "No se pudo conectar con la base de datos MySQL. "
            "Revisa el servidor y las credenciales"
        ) from None

    return conexion_bd

