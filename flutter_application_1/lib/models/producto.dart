import 'package:equatable/equatable.dart';

class Producto extends Equatable {
  final String id;
  final String nombre;
  final String categoria;
  final double precioBase;
  final List<String> sabores;
  final List<String> toppings;

  const Producto({
    required this.id,
    required this.nombre,
    required this.categoria,
    required this.precioBase,
    required this.sabores,
    required this.toppings,
  });

  factory Producto.fromJson(Map<String, dynamic> json) => Producto(
        id: json['id'] as String,
        nombre: json['nombre'] as String,
        categoria: json['categoria'] as String,
        precioBase: (json['precioBase'] as num).toDouble(),
        sabores: List<String>.from(json['sabores'] as List),
        toppings: List<String>.from(json['toppings'] as List),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'nombre': nombre,
        'categoria': categoria,
        'precioBase': precioBase,
        'sabores': sabores,
        'toppings': toppings,
      };

  Producto copyWith({
    String? id,
    String? nombre,
    String? categoria,
    double? precioBase,
    List<String>? sabores,
    List<String>? toppings,
  }) =>
      Producto(
        id: id ?? this.id,
        nombre: nombre ?? this.nombre,
        categoria: categoria ?? this.categoria,
        precioBase: precioBase ?? this.precioBase,
        sabores: sabores ?? this.sabores,
        toppings: toppings ?? this.toppings,
      );

  @override
  List<Object?> get props => [id, nombre, categoria, precioBase, sabores, toppings];
}
