import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../app_colors.dart';
import 'menu_screen.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback? onToggleTheme;

  const SplashScreen({super.key, this.onToggleTheme});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _floatCtrl;

  @override
  void initState() {
    super.initState();
    _floatCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    _floatCtrl.repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final logoSize = size.width * 0.3;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.brandTeal,
              AppColors.brandTealLight,
            ],
          ),
        ),
        child: Stack(
          children: [
            // Decorative elements
            ..._buildDecorations(),
            // Theme toggle
            if (widget.onToggleTheme != null)
              Positioned(
                top: MediaQuery.of(context).padding.top + 8,
                right: 16,
                child: Material(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    onTap: widget.onToggleTheme,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.dark_mode_rounded,
                        color: Colors.white.withOpacity(0.8),
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ),
            // Main content
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo
                  AnimatedBuilder(
                    animation: _floatCtrl,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(
                            0, sin(_floatCtrl.value * pi) * 8),
                        child: child,
                      );
                    },
                    child: Container(
                      width: logoSize,
                      height: logoSize,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.25),
                          width: 2.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withOpacity(0.1),
                            blurRadius: 30,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      padding: EdgeInsets.all(logoSize * 0.15),
                      child: Image.asset(
                        'assets/images/miskyrolly.jpeg',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ).animate().scale(
                    begin: const Offset(0.4, 0.4),
                    duration: 800.ms,
                    curve: Curves.easeOutBack,
                  ),

                  const SizedBox(height: 32),

                  // Welcome text
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 4,
                            height: 4,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'BIENVENIDO A',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.8),
                              letterSpacing: 4,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.favorite,
                            size: 12,
                            color: AppColors.rojoCorazon,
                          ),
                        ],
                      ).animate().fadeIn(
                        duration: 400.ms,
                        delay: 400.ms,
                      ).slideY(begin: 0.2, duration: 400.ms, delay: 400.ms),

                      const SizedBox(height: 12),
                      Text(
                        'MISKY ROLLY',
                        style: GoogleFonts.poppins(
                          fontSize: 38,
                          fontWeight: FontWeight.w900,
                          color: AppColors.azulOscuro,
                          letterSpacing: 8,
                          height: 1.0,
                        ),
                      ).animate().fadeIn(
                        duration: 500.ms,
                        delay: 500.ms,
                      ).slideY(
                        begin: 0.2,
                        duration: 500.ms,
                        delay: 500.ms,
                        curve: Curves.easeOutCubic,
                      ),

                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'HELADERÍA',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: Colors.white70,
                            letterSpacing: 6,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ).animate().fadeIn(
                        duration: 400.ms,
                        delay: 600.ms,
                      ),
                    ],
                  ),

                  const SizedBox(height: 50),

                  // Ingresar button
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (_, _, _) =>
                                const MenuScreen(),
                            transitionsBuilder: (_, a, _, child) =>
                                FadeTransition(
                                    opacity: a, child: child),
                            transitionDuration:
                                const Duration(milliseconds: 500),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(28),
                      child: Container(
                        width: 200,
                        height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.rosaFuerte,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.rosaFuerte
                                  .withOpacity(0.4),
                              blurRadius: 20,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'INGRESAR',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 3,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ).animate().fadeIn(
                    duration: 500.ms,
                    delay: 800.ms,
                  ).slideY(
                    begin: 0.3,
                    duration: 500.ms,
                    delay: 800.ms,
                    curve: Curves.easeOutCubic,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDecorations() {
    final items = [
      _DecoData(Icons.star_rounded, 18, const Alignment(-0.88, -0.65), 0.0),
      _DecoData(Icons.favorite_rounded, 22,
          const Alignment(0.88, -0.7), 1.5),
      _DecoData(
          Icons.star_rounded, 14, const Alignment(-0.75, 0.15), 2.0),
      _DecoData(Icons.favorite_rounded, 16,
          const Alignment(0.78, 0.2), 0.8),
      _DecoData(
          Icons.star_rounded, 10, const Alignment(0.0, -0.9), 1.0),
    ];
    return items.map((d) => _buildIcon(d)).toList();
  }

  Widget _buildIcon(_DecoData d) {
    return AnimatedBuilder(
      animation: _floatCtrl,
      builder: (context, _) {
        final offset =
            sin(_floatCtrl.value * 2 * pi + d.phase) * 12;
        return Transform.translate(
          offset: Offset(0, offset),
          child: Align(
            alignment: d.align,
            child: Opacity(
              opacity: 0.12,
              child: Icon(d.icon, size: d.size, color: Colors.white),
            ),
          ),
        );
      },
    );
  }
}

class _DecoData {
  final IconData icon;
  final double size;
  final Alignment align;
  final double phase;
  const _DecoData(this.icon, this.size, this.align, this.phase);
}
