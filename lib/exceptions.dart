class ExceptionVacio implements Exception {
  String mensaje;
  ExceptionVacio(this.mensaje);

  @override
  String toString() {
    return "Error: $mensaje";
  }
}

class ExceptionDisponible implements Exception {
  String mensaje;
  ExceptionDisponible(this.mensaje);

  @override
  String toString() {
    return "Error: $mensaje";
  }
}

class ExceptionNotExist implements Exception {
  String mensaje;
  ExceptionNotExist(this.mensaje);

  @override
  String toString() {
    return "Error: $mensaje";
  }
}