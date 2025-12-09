class GarrafonStats {
  final String nombre;
  final int garrafonesLlenos;
  final int garrafonesVacios;

  GarrafonStats({
    required this.nombre,
    required this.garrafonesLlenos,
    required this.garrafonesVacios,
  });

  factory GarrafonStats.fromJson(Map<String, dynamic> json) {
    return GarrafonStats(
      nombre: json['nombre'],
      garrafonesLlenos: int.parse(json['garrafones_llenos']),
      garrafonesVacios: int.parse(json['garrafones_vacios']),
    );
  }
}