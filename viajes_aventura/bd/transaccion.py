from contextlib import contextmanager
from mysql.connector import Error

from viajes_aventura.bd.conexion import obtener_conexion

@contextmanager
def transaccion_bd(escritura=False):
    conexion = obtener_conexion()
    cursor = None

    try:
        conexion.start_transaction(readonly=not escritura)
        cursor = conexion.cursor(dictionary=True)
        yield cursor

        if escritura:
            conexion.commit()
        else:
            conexion.rollback()

    except Error:
        conexion.rollback()
        raise RuntimeError(
            "No se pudo completar la operación en MySQL."
        ) from None

    except Exception:
        raise

    finally:
        try:
            if cursor is not None:
                cursor.close()
        finally:
            conexion.close()