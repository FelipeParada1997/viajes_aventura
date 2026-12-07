import os
from pathlib import Path

from dotenv import load_dotenv

RAIZ_PROYECTO= Path(__file__).resolve().parent.parent.parent
load_dotenv(RAIZ_PROYECTO / '.env')

def obtener_configuracion_bd():

    try:
        puerto = int(os.getenv("DB_PORT", "3306"))
    except ValueError:
        raise ValueError("Se espera un numero entero") from None

    if not 1 <= puerto <= 65535:
        raise ValueError("DB_PORT debe estar entre 1 y 65535")

    configuracion = {
        "host": os.getenv("DB_HOST", "127.0.0.1"),
        "port": puerto,
        "user": os.getenv("DB_USER"),
        "password": os.getenv("DB_PASSWORD"),
    }

    for campo in ("host" , "user"):
        if not configuracion[campo]:
            raise ValueError(f"Falta configurar el campo de conexion: {campo}")

    if configuracion["password"] is None:
        raise ValueError("Falta definir DB_PASSWORD")

    nombre_bd = os.getenv("DB_NAME", "").strip()
    if nombre_bd:
        configuracion["database"] = nombre_bd

    return configuracion


