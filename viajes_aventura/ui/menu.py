
class Menu:

    def mostrar_menu(self):
        while True:

            print("\n===Viajes Aventura===")
            print("1. Registrarse")
            print("2. Iniciar Sesion")
            print("0. Salir")

            opcion = int(input("Seleccione una opcion: ").strip())

            match opcion:
                case 1: print("eligio registrarse")
                case 2: print("eligio iniciar")
                case 0:
                    print("eligio salir")
                    break
                case _:
                    print("opcion invalida")


