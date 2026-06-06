import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/pedido_mesa.dart';
import '../models/item_carrito.dart';

class PedidosState {
  final int? mesaActiva;
  final Map<int, PedidoMesa> pedidosPorMesa;

  const PedidosState({
    this.mesaActiva,
    this.pedidosPorMesa = const {},
  });

  PedidosState copyWith({
    int? mesaActiva,
    Map<int, PedidoMesa>? pedidosPorMesa,
  }) =>
      PedidosState(
        mesaActiva: mesaActiva ?? this.mesaActiva,
        pedidosPorMesa: pedidosPorMesa ?? this.pedidosPorMesa,
      );
}

class PedidosNotifier extends Notifier<PedidosState> {
  @override
  PedidosState build() => const PedidosState();

  void seleccionarMesa(int mesaId) {
    if (!state.pedidosPorMesa.containsKey(mesaId)) {
      state = state.copyWith(
        mesaActiva: mesaId,
        pedidosPorMesa: {
          ...state.pedidosPorMesa,
          mesaId: PedidoMesa(mesaId: mesaId, items: []),
        },
      );
    } else {
      state = state.copyWith(mesaActiva: mesaId);
    }
  }

  void agregarItem(ItemCarrito item) {
    final mesa = state.mesaActiva;
    if (mesa == null) return;

    final pedidoActual = state.pedidosPorMesa[mesa];
    if (pedidoActual == null) return;

    state = state.copyWith(
      pedidosPorMesa: {
        ...state.pedidosPorMesa,
        mesa: pedidoActual.copyWith(
          items: [...pedidoActual.items, item],
        ),
      },
    );
  }

  void eliminarItem(String itemId) {
    final mesa = state.mesaActiva;
    if (mesa == null) return;

    final pedidoActual = state.pedidosPorMesa[mesa];
    if (pedidoActual == null) return;

    state = state.copyWith(
      pedidosPorMesa: {
        ...state.pedidosPorMesa,
        mesa: pedidoActual.copyWith(
          items: pedidoActual.items.where((i) => i.id != itemId).toList(),
        ),
      },
    );
  }

  void confirmarPedido() {
    final mesa = state.mesaActiva;
    if (mesa == null) return;

    final pedidoActual = state.pedidosPorMesa[mesa];
    if (pedidoActual == null) return;

    state = state.copyWith(
      pedidosPorMesa: {
        ...state.pedidosPorMesa,
        mesa: pedidoActual.copyWith(estado: EstadoPedido.confirmado),
      },
    );
  }

  void limpiarMesaActiva() {
    state = state.copyWith(mesaActiva: null);
  }

  PedidoMesa? get pedidoActivo {
    final mesa = state.mesaActiva;
    if (mesa == null) return null;
    return state.pedidosPorMesa[mesa];
  }
}

final pedidosProvider = NotifierProvider<PedidosNotifier, PedidosState>(
  PedidosNotifier.new,
);
