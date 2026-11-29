import 'exceptions.dart';
import 'model.dart';

class GestionBiblioteca {
  List<Libro> libros = [];
  Map<String, Libro> mapaLibros = {};
  List<Usuario> usuarios = [];
  List<String> historial = [];
  bool ordenado = false;

  void registrarUsuario(Usuario usuario) {
    usuarios.add(usuario);
    historial.add("Registro usuario: ${usuario.nombre}");
    print("Usuario registrado. Usuario: ${usuario.nombre} | Telefono: ${usuario.numeroTelefono} | Correo: ${usuario.correo}");
  }

  void registrarLibro(Libro libro) {
    if (mapaLibros.containsKey(libro.titulo)) {
      throw ExceptionDisponible("Ya existe un libro con ese titulo");
    }
    libros.add(libro);
    mapaLibros[libro.titulo] = libro;
    ordenado = false;
    historial.add("Registro libro: ${libro.titulo}");
    print("Titulo: ${libro.titulo} | Autor: ${libro.autor}");
  }

  void eliminarLibro(String tituloEliminar) {
    if (libros.isEmpty) {
      throw ExceptionVacio("Actualmente no hay libros disponibles");
    }
    Libro? libro = mapaLibros[tituloEliminar];
    if (libro != null) {
      if (libro.disponible == true) {
        mapaLibros.remove(tituloEliminar);
        libros.remove(libro);
        historial.add("Elimino libro: ${libro.titulo}");
        print("${libro.titulo} eliminado");
      } else {
        throw ExceptionDisponible("${libro.titulo} No disponible para eliminar");
      }
    } else {
      throw ExceptionNotExist("Este libro no existe");
    }
  }

  void mostrarCatalogo() {
    if (libros.isEmpty) {
      throw ExceptionVacio("No hay libros actualmente");
    }
    print("Catalogo de libros disponibles: \n");
    for (var mostrarLibros in libros) {
      if (mostrarLibros.disponible == true) {
        print("Titulo: ${mostrarLibros.titulo} | autor: ${mostrarLibros.autor} | Estado: ${mostrarLibros.disponible}\n");
      }
    }
    print("Catalogo de libros no disponibles: \n");
    for (var mostrarLibros in libros) {
      if (mostrarLibros.disponible == false) {
        print("Titulo: ${mostrarLibros.titulo} | autor: ${mostrarLibros.autor} | Estado: ${mostrarLibros.disponible} | En espera: ${mostrarLibros.espera.length}");
      }
    }
  }

  void mostrarUsuarios() {
    if (usuarios.isEmpty) {
      throw ExceptionVacio("No hay usuarios registrados");
    }
    for (var mostrarUsuarios in usuarios) {
      print("Usuario: ${mostrarUsuarios.nombre} | Correo: ${mostrarUsuarios.correo}");
    }
  }

  // Tabla Hash: busqueda por titulo 
  void buscarHash(String titulo) {
    if (mapaLibros.isEmpty) {
      throw ExceptionVacio("No hay libros actualmente");
    }
    Libro? libro = mapaLibros[titulo];
    if (libro != null) {
      print("Titulo: ${libro.titulo} | autor: ${libro.autor} | Estado: ${libro.disponible}");
    } else {
      throw ExceptionNotExist("No existe ese titulo en el catalogo");
    }
  }

  // Busqueda Secuencial por autor
  void buscarPorAutor(String autor) {
    if (libros.isEmpty) {
      throw ExceptionVacio("No hay libros actualmente");
    }
    bool encontrado = false;
    print("Catalogo por autor:\n");
    for (var mostrarLibros in libros) {
      if (autor == mostrarLibros.autor) {
        print("autor: ${mostrarLibros.autor} | Titulo: ${mostrarLibros.titulo} | Estado: ${mostrarLibros.disponible}");
        encontrado = true;
      }
    }
    if (encontrado == false) {
      throw ExceptionNotExist("No existe ese autor en el catalogo");
    }
  }

  // Burbuja 
  void ordenarBurbuja() {
    if (libros.isEmpty) {
      throw ExceptionVacio("No hay libros actualmente");
    }
    for (int i = 0; i < libros.length - 1; i++) {
      for (int j = 0; j < libros.length - 1 - i; j++) {
        String tituloActual = libros[j].titulo;
        String tituloSiguiente = libros[j + 1].titulo;

        // Si tituloActual va DESPUES que tituloSiguiente, se intercambian
        if (tituloActual.compareTo(tituloSiguiente) > 0) {
          Libro temporal = libros[j];
          libros[j] = libros[j + 1];
          libros[j + 1] = temporal;
        }
      }
    }
    ordenado = true;
    historial.add("Ordeno libros (Burbuja)");
    print("Libros ordenados por titulo");
  }

  // Seleccion 
  void ordenarSeleccion() {
    if (libros.isEmpty) {
      throw ExceptionVacio("No hay libros actualmente");
    }
    for (int i = 0; i < libros.length - 1; i++) {
      int menor = i;
      for (int j = i + 1; j < libros.length; j++) {
        String tituloActual = libros[j].titulo;
        String tituloDelMenor = libros[menor].titulo;

        // Si tituloActual va ANTES que el menor actual, guardamos su posicion
        if (tituloActual.compareTo(tituloDelMenor) < 0) {
          menor = j;
        }
      }
      // Intercambiar la posicion actual con la del libro mas chico encontrado
      Libro temporal = libros[i];
      libros[i] = libros[menor];
      libros[menor] = temporal;
    }
    ordenado = true;
    historial.add("Ordeno libros (Seleccion)");
    print("Libros ordenados por titulo");
  }

  // Busqueda Binaria y Divide y Venceras + Recursividad 
  void buscarPorTitulo(String titulo) {
    if (libros.isEmpty) {
      throw ExceptionVacio("No hay libros actualmente");
    }
    if (ordenado == false) {
      throw ExceptionDisponible("Primero ordena los libros antes de buscar");
    }

    int inicio = 0;
    int fin = libros.length - 1;
    busquedaBinaria(titulo, inicio, fin);
  }

  void busquedaBinaria(String tituloBuscado, int inicio, int fin) {
    // Caso base 1: ya no hay rango donde buscar, el libro no existe
    if (inicio > fin) {
      throw ExceptionNotExist("No existe ese titulo en el catalogo");
    }

    // 1. Calcular la posicion del centro
    int suma = inicio + fin;
    int medio = suma ~/ 2;

    // 2. Obtener el libro que esta en el centro
    Libro libroDelMedio = libros[medio];
    String tituloDelMedio = libroDelMedio.titulo;

    // 3.  si el titulo del centro es igual al que buscamos
    if (tituloDelMedio == tituloBuscado) {
      print("Titulo: ${libroDelMedio.titulo} | autor: ${libroDelMedio.autor} | Estado: ${libroDelMedio.disponible}");
      return;
    }

    // 4. Comparar alfabeticamente para saber si ir a la derecha o a la izquierda
    int comparacion = tituloDelMedio.compareTo(tituloBuscado);

    if (comparacion < 0) {
      int nuevoInicio = medio + 1;
      busquedaBinaria(tituloBuscado, nuevoInicio, fin);
    } else {
      int nuevoFin = medio - 1;
      busquedaBinaria(tituloBuscado, inicio, nuevoFin);
    }
  }

  // Prestamo y Cola de espera
  void prestarLibro(String titulo, String nombreUsuario) {
    if (libros.isEmpty) {
      throw ExceptionVacio("No hay libros disponibles actualmente");
    }
    Libro? libro = mapaLibros[titulo];
    if (libro != null) {
      if (libro.disponible == true) {
        libro.disponible = false;
        historial.add("Prestamo: ${libro.titulo} a $nombreUsuario");
        print("${libro.titulo} prestado a $nombreUsuario | fecha: ${DateTime.now()}");
      } else {
        libro.espera.add(nombreUsuario);
        historial.add("Espera: $nombreUsuario espera ${libro.titulo}");
        print("${libro.titulo} no esta disponible. $nombreUsuario paso a la cola de espera.");
      }
    } else {
      throw ExceptionNotExist("Este libro no existe");
    }
  }

  // Devolucion,siguiente en la cola
  void devolucion(String titulo) {
    if (libros.isEmpty) {
      throw ExceptionVacio("No hay libros disponibles actualmente");
    }
    Libro? libro = mapaLibros[titulo];
    if (libro != null) {
      if (libro.disponible == false) {
        historial.add("Devolucion: ${libro.titulo}");
        if (libro.espera.isNotEmpty) {
          String siguiente = libro.espera.removeAt(0);
          historial.add("Prestamo por cola: ${libro.titulo} a $siguiente");
          print("${libro.titulo} devuelto y prestado al siguiente en espera: $siguiente");
        } else {
          libro.disponible = true;
          print("${libro.titulo} devuelto | fecha: ${DateTime.now()}");
        }
      } else {
        throw ExceptionDisponible("${libro.titulo} No esta disponible para devolver");
      }
    } else {
      throw ExceptionNotExist("Este libro no existe");
    }
  }

  // Pila Historial
  void mostrarHistorial() {
    if (historial.isEmpty) {
      throw ExceptionVacio("No hay historial todavia");
    }
    print("Historial:");
    for (int i = historial.length - 1; i >= 0; i--) {
      print(historial[i]);
    }
  }

  void borrarHistorial() {
    if (historial.isEmpty) {
      throw ExceptionVacio("No hay historial todavia");
    }
    String borrado = historial.removeLast();
    print("Se borro del historial: $borrado");
  }
}