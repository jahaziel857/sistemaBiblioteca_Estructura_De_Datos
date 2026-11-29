class Libro {
  String titulo;
  String autor = "";
  bool disponible = true;
  List<String> espera = [];

  Libro({required this.titulo, required this.autor});
}

class Usuario {
  String nombre;
  String numeroTelefono;
  String correo;

  Usuario({
    required this.nombre,
    required this.numeroTelefono,
    required this.correo,
  });
}