import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/productos_data.dart';
import '../providers/pedidos_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/empty_state_widget.dart';
import 'carrito_page.dart';

class CategoriasScreen extends ConsumerWidget {
  final int mesa;
  final String categoria;

  const CategoriasScreen({
    super.key,
    required this.mesa,
    required this.categoria,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final productos = ProductosData.obtenerPorCategoria(categoria);
    final pedidoActivo = ref.watch(pedidosProvider.select((s) {
      final mesaState = s.mesaActiva;
      if (mesaState == null) return null;
      return s.pedidosPorMesa[mesaState];
    }));
    final itemsCount = pedidoActivo?.cantidadItems ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: Text('Mesa $mesa — $categoria'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_rounded),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CarritoPage(mesa: mesa),
                  ),
                ),
              ),
              if (itemsCount > 0)
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: colorScheme.error,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.error.withOpacity(0.3),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Text(
                      '$itemsCount',
                      style: TextStyle(
                        color: colorScheme.onError,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: productos.isEmpty
          ? EmptyStateWidget(
              icon: Icons.inventory_2_outlined,
              title: 'No hay productos disponibles',
              subtitle: 'Esta categoría no tiene productos aún',
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              itemCount: productos.length + 1,
              separatorBuilder: (_, _) => const SizedBox(height: 2),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 4,
                          height: 20,
                          decoration: BoxDecoration(
                            color: colorScheme.primary,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Seleccione un producto',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  );
                }
                final producto = productos[index - 1];
                return ProductCard(
                  producto: producto,
                  mesa: mesa,
                  index: index,
                );
              },
            ),
    );
  }
}
