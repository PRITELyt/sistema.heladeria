import 'package:equatable/equatable.dart';
import 'producto.dart';

class ItemCarrito extends Equatable {
  final String id;
  final Producto producto;
  final String saborSeleccionado;
  final List<String> toppingsSeleccionados;
  final int cantidad;
  final double precioUnitario;

  const ItemCarrito({
    required this.id,
    required this.producto,
    required this.saborSeleccionado,
    required this.toppingsSeleccionados,
    required this.cantidad,
    required this.precioUnitario,
  });

  double get precioTotal => precioUnitario * cantidad;

  factory ItemCarrito.fromJson(Map<String, dynamic> json) => ItemCarrito(
        id: json['id'] as String,
        producto: Producto.fromJson(json['producto'] as Map<String, dynamic>),
        saborSeleccionado: json['saborSeleccionado'] as String,
        toppingsSeleccionados: List<String>.from(json['toppingsSeleccionados'] as List),
        cantidad: json['cantidad'] as int,
        precioUnitario: (json['precioUnitario'] as num).toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'producto': producto.toJson(),
        'saborSeleccionado': saborSeleccionado,
        'toppingsSeleccionados': toppingsSeleccionados,
        'cantidad': cantidad,
        'precioUnitario': precioUnitario,
      };

  ItemCarrito copyWith({
    String? id,
    Producto? producto,
    String? saborSeleccionado,
    List<String>? toppingsSeleccionados,
    int? cantidad,
    double? precioUnitario,
  }) =>
      ItemCarrito(
        id: id ?? this.id,
        producto: producto ?? this.producto,
        saborSeleccionado: saborSeleccionado ?? this.saborSeleccionado,
        toppingsSeleccionados: toppingsSeleccionados ?? this.toppingsSeleccionados,
        cantidad: cantidad ?? this.cantidad,
        precioUnitario: precioUnitario ?? this.precioUnitario,
      );

  @override
  List<Object?> get props => [id, producto, saborSeleccionado, toppingsSeleccionados, cantidad, precioUnitario];
}
