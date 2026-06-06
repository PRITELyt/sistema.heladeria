import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/pedidos_provider.dart';
import 'categorias_screen.dart';

class SeleccionMesaScreen extends ConsumerStatefulWidget {
  const SeleccionMesaScreen({super.key});

  @override
  ConsumerState<SeleccionMesaScreen> createState() =>
      _SeleccionMesaScreenState();
}

class _SeleccionMesaScreenState extends ConsumerState<SeleccionMesaScreen> {
  void _seleccionarMesa(int mesa) {
    ref.read(pedidosProvider.notifier).seleccionarMesa(mesa);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final mesaActiva = ref.watch(pedidosProvider.select((s) => s.mesaActiva));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Realizar Pedido'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section: Mesa
            Row(
              children: [
                Container(
                  width: 4,
                  height: 24,
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Seleccionar Mesa',
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ).animate().fadeIn(duration: 400.ms).slideY(
              begin: 0.2,
              duration: 400.ms,
              curve: Curves.easeOutCubic,
            ),
            const SizedBox(height: 6),
            Text(
              'Elija la mesa del cliente',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: colorScheme.onSurfaceVariant,
              ),
            ).animate().fadeIn(duration: 400.ms, delay: 100.ms),
            const SizedBox(height: 20),

            // Table circles
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: List.generate(8, (i) => i + 1).map((n) {
                final selected = mesaActiva == n;
                return _TableCircle(
                  number: n,
                  selected: selected,
                  onTap: () => _seleccionarMesa(n),
                ).animate().fadeIn(
                  duration: 300.ms,
                  delay: (100 * n).ms,
                ).scale(
                  begin: const Offset(0.8, 0.8),
                  duration: 300.ms,
                  delay: (100 * n).ms,
                  curve: Curves.easeOutCubic,
                );
              }).toList(),
            ),

            const SizedBox(height: 40),

            // Section: Categoría
            Row(
              children: [
                Container(
                  width: 4,
                  height: 24,
                  decoration: BoxDecoration(
                    color: colorScheme.secondary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '¿Qué desea pedir?',
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ).animate().fadeIn(duration: 400.ms, delay: 300.ms),
            const SizedBox(height: 6),
            Text(
              'Seleccione una categoría',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: colorScheme.onSurfaceVariant,
              ),
            ).animate().fadeIn(duration: 400.ms, delay: 350.ms),
            const SizedBox(height: 20),

            // Category cards
            _CategoriaCard(
              icon: Icons.local_fire_department_rounded,
              nombre: 'Helados Fritos',
              descripcion: 'Helados con un toque crujiente',
              gradientColors: [
                colorScheme.tertiaryContainer,
                colorScheme.tertiary,
              ],
              onTap: () => _irACategoria(context, 'Helados Fritos'),
            ).animate().fadeIn(duration: 400.ms, delay: 400.ms).slideY(
              begin: 0.1,
              duration: 400.ms,
              delay: 400.ms,
              curve: Curves.easeOutCubic,
            ),

            const SizedBox(height: 14),

            _CategoriaCard(
              icon: Icons.coffee_rounded,
              nombre: 'Frappes',
              descripcion: 'Bebidas frías y cremosas',
              gradientColors: [
                Colors.brown.withOpacity(0.2),
                const Color(0xFF8B5E3C),
              ],
              onTap: () => _irACategoria(context, 'Frappes'),
            ).animate().fadeIn(duration: 400.ms, delay: 500.ms).slideY(
              begin: 0.1,
              duration: 400.ms,
              delay: 500.ms,
              curve: Curves.easeOutCubic,
            ),

            const SizedBox(height: 14),

            _CategoriaCard(
              icon: Icons.local_cafe_rounded,
              nombre: 'Milkshake',
              descripcion: 'Batidos espesos y deliciosos',
              gradientColors: [
                colorScheme.errorContainer,
                colorScheme.error,
              ],
              onTap: () => _irACategoria(context, 'Milkshake'),
            ).animate().fadeIn(duration: 400.ms, delay: 600.ms).slideY(
              begin: 0.1,
              duration: 400.ms,
              delay: 600.ms,
              curve: Curves.easeOutCubic,
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  void _irACategoria(BuildContext context, String categoria) {
    final mesaActiva = ref.read(pedidosProvider.select((s) => s.mesaActiva));
    if (mesaActiva == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.info_outline_rounded,
                  color: Colors.white, size: 20),
              SizedBox(width: 10),
              Text('Primero seleccione una mesa',
                  style: TextStyle(color: Colors.white)),
            ],
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoriasScreen(
          mesa: mesaActiva,
          categoria: categoria,
        ),
      ),
    );
  }
}

class _TableCircle extends StatelessWidget {
  final int number;
  final bool selected;
  final VoidCallback onTap;

  const _TableCircle({
    required this.number,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: selected
              ? colorScheme.primary
              : colorScheme.surface,
          border: Border.all(
            color: selected
                ? colorScheme.primary
                : colorScheme.outlineVariant,
            width: selected ? 2 : 1.5,
          ),
          boxShadow: [
            if (selected)
              BoxShadow(
                color: colorScheme.primary.withOpacity(0.35),
                blurRadius: 14,
                spreadRadius: 1,
              ),
            if (!selected)
              BoxShadow(
                color: colorScheme.shadow.withOpacity(0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
          ],
        ),
        child: Center(
          child: Text(
            '$number',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: selected
                  ? colorScheme.onPrimary
                  : colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoriaCard extends StatefulWidget {
  final IconData icon;
  final String nombre;
  final String descripcion;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const _CategoriaCard({
    required this.icon,
    required this.nombre,
    required this.descripcion,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  State<_CategoriaCard> createState() => _CategoriaCardState();
}

class _CategoriaCardState extends State<_CategoriaCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.98 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: colorScheme.outlineVariant.withOpacity(0.5),
            ),
            boxShadow: [
              BoxShadow(
                color: colorScheme.shadow.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: widget.gradientColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  widget.icon,
                  size: 30,
                  color: colorScheme.surface,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.nombre,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.descripcion,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: colorScheme.onSurfaceVariant.withOpacity(0.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
