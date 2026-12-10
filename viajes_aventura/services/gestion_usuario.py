
import bcrypt

class GestionUsuario:

    @staticmethod
    def _validar_clave(clave):
        if not isinstance(clave, str):
            raise ValueError("La contraseña debe ser texto")

        if len(clave) < 8:
            raise ValueError("La contraseña debe ser de 8 caracteres o mas")

        clave_bytes = clave.encode('utf-8')

        if len(clave_bytes) > 72:
            raise ValueError("La contraseña no puede superar 72 bytes en UTF-8")

        return clave_bytes

    @staticmethod
    def hashear_clave(clave):
        clave_bytes = GestionUsuario._validar_clave(clave)

        sal = bcrypt.gensalt(rounds=12)

        hash_bytes = bcrypt.hashpw(clave_bytes, sal)

        #este print es netamente para revisar que se haya creado correctamente. despues se eliminara esta linea de codigo
        print("Hash de clave: ", hash_bytes)
        clave_hash = hash_bytes.decode('ascii')

        return hash

    @staticmethod
    def verificar_clave(clave, clave_hash):
        clave_bytes = GestionUsuario._validar_clave(clave)

        if not isinstance(clave_hash, str):
            raise RuntimeError("No se puede verificar la credencial almacenada")

        try:
            verifica_clave = bcrypt.checkpw(clave_bytes, clave_hash.encode('ascii'))
        except(ValueError, UnicodeError):
            raise RuntimeError("No se pudo verificar la credencial almacenada") from None

        return verifica_clave

