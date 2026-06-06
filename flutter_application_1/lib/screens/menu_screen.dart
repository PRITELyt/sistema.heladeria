import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'seleccion_mesa_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Misky Rolly',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              const Spacer(flex: 1),
              Text(
                '¿Qué deseas hacer?',
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface,
                ),
              ).animate().fadeIn(duration: 400.ms).slideY(
                begin: 0.2,
                duration: 400.ms,
                curve: Curves.easeOutCubic,
              ),
              const SizedBox(height: 10),
              Text(
                'Elige una opción para comenzar',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: colorScheme.onSurfaceVariant,
                ),
              ).animate().fadeIn(
                duration: 400.ms,
                delay: 100.ms,
              ).slideY(
                begin: 0.2,
                duration: 400.ms,
                delay: 100.ms,
                curve: Curves.easeOutCubic,
              ),
              const Spacer(flex: 2),
              Expanded(
                flex: 5,
                child: Row(
                  children: [
                    Expanded(
                      child: _MenuCard(
                        icon: Icons.shopping_cart_rounded,
                        label: 'Realizar Pedido',
                        description: 'Nuevo pedido para una mesa',
                        color: colorScheme.primary,
                        gradientColors: [
                          colorScheme.primaryContainer,
                          colorScheme.primary,
                        ],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const SeleccionMesaScreen(),
                            ),
                          );
                        },
                      ).animate().fadeIn(
                        duration: 500.ms,
                        delay: 300.ms,
                      ).slideX(
                        begin: -0.2,
                        duration: 500.ms,
                        delay: 300.ms,
                        curve: Curves.easeOutCubic,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _MenuCard(
                        icon: Icons.receipt_long_rounded,
                        label: 'Generar Boleta',
                        description: 'Imprimir comprobante',
                        color: colorScheme.tertiary,
                        gradientColors: [
                          colorScheme.tertiaryContainer,
                          colorScheme.tertiary,
                        ],
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text(
                                  'Función próximamente disponible'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                      ).animate().fadeIn(
                        duration: 500.ms,
                        delay: 400.ms,
                      ).slideX(
                        begin: 0.2,
                        duration: 500.ms,
                        delay: 400.ms,
                        curve: Curves.easeOutCubic,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuCard extends StatefulWidget {
  final IconData icon;
  final String label;
  final String description;
  final Color color;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icon,
    required this.label,
    required this.description,
    required this.color,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  State<_MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<_MenuCard> {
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
        scale: _pressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        child: Container(
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: colorScheme.outlineVariant.withOpacity(0.5),
            ),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.12),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: widget.gradientColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: widget.color.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  widget.icon,
                  size: 44,
                  color: colorScheme.surface,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  widget.label,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: colorScheme.onSurface,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  widget.description,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
