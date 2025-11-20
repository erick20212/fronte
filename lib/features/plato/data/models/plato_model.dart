import 'package:examen/features/plato/domain/entities/plato.dart';

class PlatoModel {
  final String nombre;
  final String descripcion;
  final double precio;

  PlatoModel({
    required this.nombre,
    required this.descripcion,
    required this.precio,
  });

  // Convertir de JSON a PlatoModel
  factory PlatoModel.fromJson(Map<String, dynamic> json) {
    return PlatoModel(
      nombre: json['nombre'],
      descripcion: json['descripcion'],
      precio: (json['precio'] as num).toDouble(),
    );
  }

  // Convertir de PlatoModel a JSON
  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
    };
  }

  // Convertir de PlatoModel a Plato (Entidad)
  Plato toEntity() {
    return Plato(
      nombre: this.nombre,
      descripcion: this.descripcion,
      precio: this.precio,
    );
  }
}
