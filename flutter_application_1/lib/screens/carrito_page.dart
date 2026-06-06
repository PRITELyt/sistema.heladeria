import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/pedidos_provider.dart';
import '../models/item_carrito.dart';
import '../widgets/empty_state_widget.dart';
import 'confirmacion_page.dart';

class CarritoPage extends ConsumerWidget {
  final int mesa;

  const CarritoPage({super.key, required this.mesa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final pedido = ref.watch(pedidosProvider.select((s) => s.pedidosPorMesa[mesa]));

    return Scaffold(
      appBar: AppBar(
        title: Text('Mesa $mesa — Carrito'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: (pedido == null || pedido.items.isEmpty)
          ? EmptyStateWidget(
              icon: Icons.shopping_cart_outlined,
              title: 'Carrito vacío',
              subtitle: 'Agrega productos desde el menú',
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    itemCount: pedido.items.length,
                    itemBuilder: (context, index) {
                      final item = pedido.items[index];
                      return _ItemCarritoCard(
                        item: item,
                        onEliminar: () {
                          ref.read(pedidosProvider.notifier).eliminarItem(item.id);
                        },
                      ).animate().fadeIn(
                        duration: 300.ms,
                        delay: (50 * index).ms,
                      ).slideX(
                        begin: 0.1,
                        duration: 300.ms,
                        delay: (50 * index).ms,
                        curve: Curves.easeOutCubic,
                      );
                    },
                  ),
                ),
                // Bottom bar
                Container(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    border: Border(
                      top: BorderSide(
                        color: colorScheme.outlineVariant.withOpacity(0.5),
                      ),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${pedido.cantidadItems} producto(s)',
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'S/ ${pedido.total.toStringAsFixed(2)}',
                                style: GoogleFonts.poppins(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        SizedBox(
                          height: 54,
                          child: FilledButton.icon(
                            onPressed: () {
                              ref.read(pedidosProvider.notifier).confirmarPedido();
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ConfirmacionPage(mesa: mesa),
                                ),
                              );
                            },
                            icon: const Icon(Icons.check_circle_rounded, size: 22),
                            label: Text(
                              'Confirmar Pedido',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _ItemCarritoCard extends StatelessWidget {
  final ItemCarrito item;
  final VoidCallback onEliminar;

  const _ItemCarritoCard({
    required this.item,
    required this.onEliminar,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colorScheme.outlineVariant.withOpacity(0.5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer.withOpacity(0.5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.icecream_rounded,
                size: 24,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${item.producto.nombre} ×${item.cantidad}',
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Sabor: ${item.saborSeleccionado}',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (item.toppingsSeleccionados.isNotEmpty)
                    Text(
                      'Toppings: ${item.toppingsSeleccionados.join(', ')}',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            Text(
              'S/ ${item.precioTotal.toStringAsFixed(2)}',
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(width: 4),
            Material(
              color: colorScheme.errorContainer.withOpacity(0.3),
              borderRadius: BorderRadius.circular(10),
              child: InkWell(
                onTap: onEliminar,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.delete_outline_rounded,
                    color: colorScheme.error,
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
