import 'package:flutter/material.dart';

/// Fondo animado con gradiente dinámico para la pantalla de título
///
/// Crea un efecto visual atractivo con:
/// - Gradientes animados
/// - Movimiento de colores sutil
/// - Optimizado para móvil sin assets
class AnimatedBackgroundOverlay extends StatefulWidget {
  /// Widget hijo a renderizar sobre el fondo
  final Widget child;

  /// Color primario del gradiente
  final Color primaryColor;

  /// Color secundario del gradiente
  final Color secondaryColor;

  /// Duración de la animación en milisegundos
  final Duration animationDuration;

  /// Constructor del overlay
  const AnimatedBackgroundOverlay({
    required this.child,
    this.primaryColor = const Color(0xFF1a1a2e),
    this.secondaryColor = const Color(0xFF16213e),
    this.animationDuration = const Duration(seconds: 8),
    super.key,
  });

  @override
  State<AnimatedBackgroundOverlay> createState() =>
      _AnimatedBackgroundOverlayState();
}

class _AnimatedBackgroundOverlayState extends State<AnimatedBackgroundOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _gradientAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    )..repeat(reverse: true);

    _gradientAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _gradientAnimation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(
                  widget.primaryColor,
                  widget.secondaryColor,
                  _gradientAnimation.value,
                )!,
                Color.lerp(
                  widget.secondaryColor,
                  widget.primaryColor,
                  _gradientAnimation.value,
                )!,
              ],
              stops: [0.0, 1.0 - _gradientAnimation.value * 0.2],
            ),
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

