import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/seleccion_mesa_screen.dart';
import 'app_colors.dart';
import 'data/productos_data.dart';
import 'models/item_carrito.dart';
import 'models/producto.dart';
import 'providers/pedidos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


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
    final productos = ProductosData.obtenerPorCategoria(categoria);
    final pedidoActivo = ref.watch(pedidosProvider.select((s) {
      final mesaState = s.mesaActiva;
      if (mesaState == null) return null;
      return s.pedidosPorMesa[mesaState];
    }));
    final itemsCount = pedidoActivo?.cantidadItems ?? 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        title: Text(
          'Mesa $mesa — $categoria',
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.azul, AppColors.celeste],
            ),
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart, color: Colors.white),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => _CarritoPage(mesa: mesa),
                  ),
                ),
              ),
              if (itemsCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.rojoCorazon,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$itemsCount',
                      style: const TextStyle(
                        color: Colors.white,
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
          ? const Center(child: Text('No hay productos disponibles'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: productos.length + 1,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Seleccione un producto',
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  );
                }
                final producto = productos[index - 1];
                return _ProductoCard(
                  producto: producto,
                  mesa: mesa,
                );
              },
            ),
    );
  }
}

class _ProductoCard extends StatelessWidget {
  final Producto producto;
  final int mesa;

  const _ProductoCard({required this.producto, required this.mesa});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _mostrarPersonalizacion(context),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.azul.withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.icecream,
                size: 30,
                color: AppColors.azul,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    producto.nombre,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A4A4A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'S/ ${producto.precioBase.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.azul,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.azul,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '+',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _mostrarPersonalizacion(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _PersonalizacionSheet(
        producto: producto,
        mesa: mesa,
      ),
    );
  }
}

// ---------- BOTTOM SHEET DE PERSONALIZACIÓN ----------

class _PersonalizacionSheet extends ConsumerStatefulWidget {
  final Producto producto;
  final int mesa;

  const _PersonalizacionSheet({
    required this.producto,
    required this.mesa,
  });

  @override
  ConsumerState<_PersonalizacionSheet> createState() =>
      _PersonalizacionSheetState();
}

class _PersonalizacionSheetState
    extends ConsumerState<_PersonalizacionSheet> {
  late String _saborSeleccionado;
  final List<String> _toppingsSeleccionados = [];
  int _cantidad = 1;

  @override
  void initState() {
    super.initState();
    _saborSeleccionado = widget.producto.sabores.first;
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.producto.precioBase * _cantidad;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.producto.nombre,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A4A4A),
                  ),
                ),
              ),
              Text(
                'Mesa ${widget.mesa}',
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.grey),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'S/ ${widget.producto.precioBase.toStringAsFixed(2)} c/u',
            style: TextStyle(fontSize: 14, color: AppColors.azul),
          ),
          const Divider(height: 28),

          // SABOR
          const Text(
            'Sabor',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF4A4A4A)),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.producto.sabores.map((sabor) {
              final selected = _saborSeleccionado == sabor;
              return ChoiceChip(
                label: Text(sabor),
                selected: selected,
                onSelected: (_) => setState(() => _saborSeleccionado = sabor),
                selectedColor: AppColors.azul.withOpacity(0.2),
                backgroundColor: Colors.grey[100],
                labelStyle: TextStyle(
                  color: selected ? AppColors.azul : Colors.grey[700],
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),

          // TOPPINGS
          const Text(
            'Toppings',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF4A4A4A)),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.producto.toppings.map((topping) {
              final selected = _toppingsSeleccionados.contains(topping);
              return FilterChip(
                label: Text(topping),
                selected: selected,
                onSelected: (value) {
                  setState(() {
                    if (value) {
                      _toppingsSeleccionados.add(topping);
                    } else {
                      _toppingsSeleccionados.remove(topping);
                    }
                  });
                },
                selectedColor: AppColors.naranja.withOpacity(0.2),
                backgroundColor: Colors.grey[100],
                checkmarkColor: AppColors.naranja,
                labelStyle: TextStyle(
                  color: selected ? AppColors.naranja : Colors.grey[700],
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),

          // CANTIDAD
          Row(
            children: [
              const Text(
                'Cantidad:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF4A4A4A)),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.remove_circle_outline, color: Colors.grey),
                onPressed: _cantidad > 1
                    ? () => setState(() => _cantidad--)
                    : null,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$_cantidad',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A4A4A),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add_circle_outline, color: AppColors.azul),
                onPressed: () => setState(() => _cantidad++),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // TOTAL Y BOTÓN
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  Text(
                    'S/ ${total.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A4A4A),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              SizedBox(
                height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.azul,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                  ),
                  onPressed: _agregarAlCarrito,
                  icon: const Icon(Icons.add_shopping_cart, size: 20),
                  label: const Text(
                    'Agregar al carrito',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  void _agregarAlCarrito() {
    final item = ItemCarrito(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      producto: widget.producto,
      saborSeleccionado: _saborSeleccionado,
      toppingsSeleccionados: List.from(_toppingsSeleccionados),
      cantidad: _cantidad,
      precioUnitario: widget.producto.precioBase,
    );

    ref.read(pedidosProvider.notifier).agregarItem(item);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${widget.producto.nombre} ×$_cantidad agregado a Mesa ${widget.mesa}'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

// ---------- CARRITO ----------

class _CarritoPage extends ConsumerWidget {
  final int mesa;

  const _CarritoPage({required this.mesa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pedido = ref.watch(pedidosProvider.select((s) => s.pedidosPorMesa[mesa]));

    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        title: Text(
          'Mesa $mesa — Carrito',
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.azul, AppColors.celeste],
            ),
          ),
        ),
      ),
      body: (pedido == null || pedido.items.isEmpty)
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Carrito vacío', style: TextStyle(fontSize: 18, color: Colors.grey)),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: pedido.items.length,
                    itemBuilder: (context, index) {
                      final item = pedido.items[index];
                      return _ItemCarritoCard(
                        item: item,
                        onEliminar: () {
                          ref.read(pedidosProvider.notifier).eliminarItem(item.id);
                        },
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, -3),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${pedido.cantidadItems} producto(s)',
                                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                              ),
                              Text(
                                'S/ ${pedido.total.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF4A4A4A),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 50,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 24),
                            ),
                            onPressed: () {
                              ref.read(pedidosProvider.notifier).confirmarPedido();
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => _ConfirmacionPage(mesa: mesa),
                                ),
                              );
                            },
                            icon: const Icon(Icons.check_circle, size: 20),
                            label: const Text(
                              'Confirmar Pedido',
                              style: TextStyle(fontWeight: FontWeight.bold),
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

  const _ItemCarritoCard({required this.item, required this.onEliminar});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${item.producto.nombre} ×${item.cantidad}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A4A4A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Sabor: ${item.saborSeleccionado}',
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                  if (item.toppingsSeleccionados.isNotEmpty)
                    Text(
                      'Toppings: ${item.toppingsSeleccionados.join(', ')}',
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    ),
                ],
              ),
            ),
            Text(
              'S/ ${item.precioTotal.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A4A4A),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
              onPressed: onEliminar,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- CONFIRMACIÓN / TICKET ----------

class _ConfirmacionPage extends ConsumerWidget {
  final int mesa;

  const _ConfirmacionPage({required this.mesa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pedido = ref.watch(pedidosProvider.select((s) => s.pedidosPorMesa[mesa]));
    final ordenNumero = DateTime.now().millisecondsSinceEpoch.toString().substring(7);

    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        title: const Text(
          'Pedido Confirmado',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,
        automaticallyImplyLeading: false,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.green, Colors.teal],
            ),
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 72, color: Colors.green),
              const SizedBox(height: 16),
              const Text(
                'Pedido Confirmado',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4A4A4A),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Mesa $mesa',
                style: TextStyle(fontSize: 18, color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'TICKET DE ESPERA',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '#$ordenNumero',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4A4A4A),
                      ),
                    ),
                    const Divider(height: 28),
                    if (pedido != null)
                      ...pedido.items.map((item) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '${item.producto.nombre} ×${item.cantidad}',
                                  style: const TextStyle(fontSize: 14),
                                ),
                                Text(
                                  'S/ ${item.precioTotal.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          )),
                    const Divider(height: 20),
                    if (pedido != null)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4A4A4A),
                            ),
                          ),
                          Text(
                            'S/ ${pedido.total.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.azul,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => _PagoPage(mesa: mesa, total: pedido?.total ?? 0),
                      ),
                    );
                  },
                  icon: const Icon(Icons.payments, size: 22),
                  label: const Text(
                    'Ir a Pagar',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  ref.read(pedidosProvider.notifier).limpiarMesaActiva();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SeleccionMesaScreen(),
                    ),
                    (route) => false,
                  );
                },
                child: const Text('Nuevo Pedido'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------- PAGO ----------

class _PagoPage extends ConsumerWidget {
  final int mesa;
  final double total;

  const _PagoPage({required this.mesa, required this.total});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        title: const Text(
          'Pago',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.amber, Colors.orange],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(Icons.receipt_long, size: 48, color: Colors.amber),
                  const SizedBox(height: 12),
                  const Text(
                    'Total a Pagar',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'S/ ${total.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A4A4A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Mesa $mesa',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => AlertDialog(
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.check_circle, size: 64, color: Colors.green),
                          const SizedBox(height: 16),
                          const Text(
                            'Pago Exitoso',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Mesa $mesa — S/ ${total.toStringAsFixed(2)}',
                            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.azul,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                                ref.read(pedidosProvider.notifier).limpiarMesaActiva();
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const SeleccionMesaScreen(),
                                  ),
                                  (route) => false,
                                );
                              },
                              child: const Text(
                                'Finalizar',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.payments, size: 24),
                label: const Text(
                  'Pagar en Efectivo',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: BorderSide(color: Colors.grey[300]!),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Pago con tarjeta próximamente'),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                },
                icon: const Icon(Icons.credit_card, size: 20),
                label: const Text('Pagar con Tarjeta', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 30),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Volver'),
            ),
          ],
        ),
      ),
    );
  }
}
