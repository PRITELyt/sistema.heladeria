import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/producto.dart';
import '../models/item_carrito.dart';
import '../providers/pedidos_provider.dart';
import '../widgets/quantity_selector.dart';

class PersonalizacionSheet extends ConsumerStatefulWidget {
  final Producto producto;
  final int mesa;

  const PersonalizacionSheet({
    super.key,
    required this.producto,
    required this.mesa,
  });

  @override
  ConsumerState<PersonalizacionSheet> createState() =>
      _PersonalizacionSheetState();
}

class _PersonalizacionSheetState extends ConsumerState<PersonalizacionSheet> {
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
    final colorScheme = Theme.of(context).colorScheme;
    final total = widget.producto.precioBase * _cantidad;

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.icecream_rounded,
                  color: colorScheme.onPrimaryContainer,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.producto.nombre,
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'S/ ${widget.producto.precioBase.toStringAsFixed(2)} c/u · Mesa ${widget.mesa}',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // SABOR
          _SectionLabel(text: 'Elige un sabor', colorScheme: colorScheme),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.producto.sabores.map((sabor) {
              final selected = _saborSeleccionado == sabor;
              return ChoiceChip(
                label: Text(sabor),
                selected: selected,
                onSelected: (_) =>
                    setState(() => _saborSeleccionado = sabor),
                selectedColor: colorScheme.primaryContainer,
                backgroundColor:
                    colorScheme.surfaceContainerHighest.withOpacity(0.5),
                labelStyle: GoogleFonts.inter(
                  color: selected
                      ? colorScheme.onPrimaryContainer
                      : colorScheme.onSurfaceVariant,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  fontSize: 13,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: selected
                        ? colorScheme.primary
                        : colorScheme.outlineVariant,
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 24),

          // TOPPINGS
          _SectionLabel(text: 'Agrega toppings', colorScheme: colorScheme),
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
                selectedColor: colorScheme.secondaryContainer,
                backgroundColor:
                    colorScheme.surfaceContainerHighest.withOpacity(0.5),
                checkmarkColor: colorScheme.onSecondaryContainer,
                labelStyle: GoogleFonts.inter(
                  color: selected
                      ? colorScheme.onSecondaryContainer
                      : colorScheme.onSurfaceVariant,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  fontSize: 13,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: selected
                        ? colorScheme.secondary
                        : colorScheme.outlineVariant,
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 24),

          // CANTIDAD & TOTAL & BOTÓN
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cantidad',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 6),
                  QuantitySelector(
                    quantity: _cantidad,
                    onIncrement: () => setState(() => _cantidad++),
                    onDecrement: () => setState(() => _cantidad--),
                    minQuantity: 1,
                  ),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Total',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'S/ ${total.toStringAsFixed(2)}',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 24),

          // BOTÓN
          SizedBox(
            width: double.infinity,
            height: 54,
            child: FilledButton.icon(
              onPressed: _agregarAlCarrito,
              icon: const Icon(Icons.add_shopping_cart_rounded, size: 20),
              label: Text(
                'Agregar al carrito',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
          ),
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
        content: Text(
          '${widget.producto.nombre} ×$_cantidad agregado a Mesa ${widget.mesa}',
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  final ColorScheme colorScheme;

  const _SectionLabel({required this.text, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: colorScheme.primary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
