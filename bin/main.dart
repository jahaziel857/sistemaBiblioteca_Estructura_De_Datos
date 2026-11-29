import 'package:proyecto_integrador/controller.dart';
import 'package:proyecto_integrador/model.dart';
import 'dart:io';

void main() {
  final GestionBiblioteca gestionBiblioteca = GestionBiblioteca();

  bool continuar = true;
  while (continuar == true) {
    try {
      print("\n===Gestion Biblioteca=== \n");
      print("Opciones:");
      print("1. Registrar usuario | 2. Registrar libro | 3. Eliminar libro | 4. Ver libros/usuarios");
      print("5. Ordenar (Burbuja) | 6. Ordenar (Seleccion) | 7. Prestamo | 8. Devolucion");
      print("9. Ver historial | 10. Borrar ultimo historial | 11. Salir");
      print("Ingrese una opcion:");
      String opcion = stdin.readLineSync()!;

      switch (opcion) {
        case "1":
          print("Ingrese los datos del nuevo usuario:");
          print("Nombre:");
          String nombre = stdin.readLineSync()!;
          print("Numero de telefono:");
          String numeroTelefono = stdin.readLineSync()!;
          print("Correo:");
          String correo = stdin.readLineSync()!;
          gestionBiblioteca.registrarUsuario(
            Usuario(nombre: nombre, numeroTelefono: numeroTelefono, correo: correo),
          );
          break;

        case "2":
          print("Ingrese el titulo: ");
          String titulo = stdin.readLineSync()!;
          print("Ingrese el nombre del autor: ");
          String autor = stdin.readLineSync()!;
          Libro libroNuevo = Libro(titulo: titulo, autor: autor);
          gestionBiblioteca.registrarLibro(libroNuevo);
          break;

        case "3":
          if (gestionBiblioteca.libros.isEmpty) {
            print("Actualmente no hay libros disponibles");
            break;
          }
          print("Ingrese el titulo del libro para eliminar: ");
          String tituloEliminar = stdin.readLineSync()!;
          gestionBiblioteca.eliminarLibro(tituloEliminar);
          break;

        case "4":
          bool salirB = false;
          while (salirB == false) {
            try {
              print("\nOpciones:");
              print("1. Mostrar catalogo | 2. Buscar por titulo (Binaria) | 3. Buscar por titulo (Hash)");
              print("4. Buscar por autor (Secuencial) | 5. Mostrar usuarios | 6. Salir");
              print("Ingrese una opcion:");
              String opcion2 = stdin.readLineSync()!;

              switch (opcion2) {
                case "1":
                  gestionBiblioteca.mostrarCatalogo();
                  break;
                case "2":
                  print("Ingrese el titulo:");
                  String titulo = stdin.readLineSync()!;
                  gestionBiblioteca.buscarPorTitulo(titulo);
                  break;
                case "3":
                  print("Ingrese el titulo:");
                  String titulo = stdin.readLineSync()!;
                  gestionBiblioteca.buscarHash(titulo);
                  break;
                case "4":
                  print("Ingrese el autor:");
                  String autor = stdin.readLineSync()!;
                  gestionBiblioteca.buscarPorAutor(autor);
                  break;
                case "5":
                  gestionBiblioteca.mostrarUsuarios();
                  break;
                case "6":
                  salirB = true;
                  break;
                default:
                  print("Opcion no valida");
              }
            } catch (e) {
              print(e);
            }
          }
          break;

        case "5":
          gestionBiblioteca.ordenarBurbuja();
          break;

        case "6":
          gestionBiblioteca.ordenarSeleccion();
          break;

        case "7":
          if (gestionBiblioteca.libros.isEmpty) {
            print("Actualmente no hay libros disponibles");
            break;
          }
          print("Ingrese el titulo: ");
          String titulo = stdin.readLineSync()!;
          print("Ingrese el nombre del usuario: ");
          String nombreUsuario = stdin.readLineSync()!;
          gestionBiblioteca.prestarLibro(titulo, nombreUsuario);
          break;

        case "8":
          if (gestionBiblioteca.libros.isEmpty) {
            print("Actualmente no hay libros disponibles");
            break;
          }
          print("Ingrese el titulo: ");
          String titulo = stdin.readLineSync()!;
          gestionBiblioteca.devolucion(titulo);
          break;

        case "9":
          gestionBiblioteca.mostrarHistorial();
          break;

        case "10":
          gestionBiblioteca.borrarHistorial();
          break;

        case "11":
          continuar = false;
          break;

        default:
          print("Opcion no valida");
      }
    } catch (e) {
      print(e);
    }
  }
}