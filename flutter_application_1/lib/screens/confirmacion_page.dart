import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/pedidos_provider.dart';
import 'pago_page.dart';
import 'seleccion_mesa_screen.dart';

class ConfirmacionPage extends ConsumerWidget {
  final int mesa;

  const ConfirmacionPage({super.key, required this.mesa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final pedido = ref.watch(pedidosProvider.select((s) => s.pedidosPorMesa[mesa]));
    final ordenNumero =
        DateTime.now().millisecondsSinceEpoch.toString().substring(7);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedido Confirmado'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Success icon
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_rounded,
                  size: 52,
                  color: colorScheme.primary,
                ),
              ).animate().scale(
                duration: 400.ms,
                curve: Curves.easeOutBack,
              ).fadeIn(duration: 300.ms),

              const SizedBox(height: 20),
              Text(
                'Pedido Confirmado',
                style: GoogleFonts.poppins(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: colorScheme.onSurface,
                ),
              ).animate().fadeIn(duration: 300.ms, delay: 200.ms),
              const SizedBox(height: 6),
              Text(
                'Mesa $mesa',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: colorScheme.onSurfaceVariant,
                ),
              ).animate().fadeIn(duration: 300.ms, delay: 300.ms),

              const SizedBox(height: 32),

              // Ticket card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: colorScheme.outlineVariant.withOpacity(0.5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.shadow.withOpacity(0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'TICKET DE ESPERA',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: colorScheme.onSurfaceVariant,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '#$ordenNumero',
                      style: GoogleFonts.poppins(
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const Divider(height: 32),
                    if (pedido != null)
                      ...pedido.items.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  '${item.producto.nombre} ×${item.cantidad}',
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Text(
                                'S/ ${item.precioTotal.toStringAsFixed(2)}',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          'S/ ${pedido?.total.toStringAsFixed(2) ?? '0.00'}',
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(
                duration: 400.ms,
                delay: 400.ms,
              ).slideY(begin: 0.1, duration: 400.ms, delay: 400.ms),

              const SizedBox(height: 32),

              // Pay button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PagoPage(
                          mesa: mesa,
                          total: pedido?.total ?? 0,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.payments_rounded, size: 22),
                  label: Text(
                    'Ir a Pagar',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ),
              ).animate().fadeIn(duration: 300.ms, delay: 600.ms),

              const SizedBox(height: 14),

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
                child: Text(
                  'Nuevo Pedido',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ).animate().fadeIn(duration: 300.ms, delay: 700.ms),
            ],
          ),
        ),
      ),
    );
  }
}
