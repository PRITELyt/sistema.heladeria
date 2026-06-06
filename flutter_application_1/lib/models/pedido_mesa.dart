import 'package:equatable/equatable.dart';
import 'item_carrito.dart';

enum EstadoPedido { pendiente, confirmado, enPreparacion, entregado }

class PedidoMesa extends Equatable {
  final int mesaId;
  final List<ItemCarrito> items;
  final EstadoPedido estado;
  final DateTime fechaCreacion;

  PedidoMesa({
    required this.mesaId,
    required this.items,
    this.estado = EstadoPedido.pendiente,
    DateTime? fechaCreacion,
  }) : fechaCreacion = fechaCreacion ?? DateTime.now();

  double get total => items.fold(0, (sum, item) => sum + item.precioTotal);
  int get cantidadItems => items.fold(0, (sum, item) => sum + item.cantidad);

  factory PedidoMesa.fromJson(Map<String, dynamic> json) => PedidoMesa(
        mesaId: json['mesaId'] as int,
        items: (json['items'] as List)
            .map((e) => ItemCarrito.fromJson(e as Map<String, dynamic>))
            .toList(),
        estado: EstadoPedido.values.firstWhere(
          (e) => e.toString() == 'EstadoPedido.${json['estado']}',
          orElse: () => EstadoPedido.pendiente,
        ),
        fechaCreacion: DateTime.parse(json['fechaCreacion'] as String),
      );

  Map<String, dynamic> toJson() => {
        'mesaId': mesaId,
        'items': items.map((e) => e.toJson()).toList(),
        'estado': estado.name,
        'fechaCreacion': fechaCreacion.toIso8601String(),
      };

  PedidoMesa copyWith({
    int? mesaId,
    List<ItemCarrito>? items,
    EstadoPedido? estado,
    DateTime? fechaCreacion,
  }) =>
      PedidoMesa(
        mesaId: mesaId ?? this.mesaId,
        items: items ?? this.items,
        estado: estado ?? this.estado,
        fechaCreacion: fechaCreacion ?? this.fechaCreacion,
      );

  @override
  List<Object?> get props => [mesaId, items, estado, fechaCreacion];
}
