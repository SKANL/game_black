import 'package:flutter/material.dart';

/// Mixin reutilizable para animaciones de glow/resplandor
/// 
/// Proporciona un AnimationController y métodos para crear efectos de brillo
/// dinámicos. Útil para efectos de hover, selección, o énfasis visual.
/// 
/// Uso:
/// ```dart
/// class MyWidget extends StatefulWidget {
///   const MyWidget({super.key});
///   
///   @override
///   State<MyWidget> createState() => _MyWidgetState();
/// }
/// 
/// class _MyWidgetState extends State<MyWidget>
///     with SingleTickerProviderStateMixin, GlowAnimationMixin {
///   
///   @override
///   void initState() {
///     super.initState();
///     initializeGlowAnimation(vsync: this);
///   }
///   
///   @override
///   Widget build(BuildContext context) {
///     return AnimatedBuilder(
///       animation: glowAnimation,
///       builder: (context, child) {
///         return Container(
///           decoration: BoxDecoration(
///             boxShadow: [
///               BoxShadow(
///                 color: Colors.cyan.withAlpha((150 * glowAnimation.value).toInt()),
///                 blurRadius: 10 + (glowAnimation.value * 20),
///                 spreadRadius: 2 + (glowAnimation.value * 4),
///               ),
///             ],
///           ),
///           child: child,
///         );
///       },
///       child: const Text('Glowing Text'),
///     );
///   }
/// }
/// ```
mixin GlowAnimationMixin<T extends StatefulWidget> on State<T>, 
    TickerProviderStateMixin<T> {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  /// Controlador de animación de glow
  AnimationController get glowController => _glowController;

  /// Animación de glow (0.0 a 1.0)
  Animation<double> get glowAnimation => _glowAnimation;

  /// Inicializar la animación de glow
  /// 
  /// Debe ser llamado en initState() del widget que usa este mixin.
  /// 
  /// [vsync] debe ser el State que implementa TickerProviderStateMixin
  /// [duration] duración de un ciclo completo de glow
  /// [repeat] si debe repetirse automáticamente
  void initializeGlowAnimation({
    required TickerProvider vsync,
    Duration duration = const Duration(milliseconds: 2000),
    bool repeat = true,
  }) {
    _glowController = AnimationController(
      duration: duration,
      vsync: vsync,
    );

    _glowAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _glowController,
      curve: Curves.easeInOut,
    ));

    if (repeat) {
      _glowController.repeat(reverse: true);
    }
  }

  /// Disparar el efecto de glow (una vez)
  void triggerGlow() {
    _glowController.forward(from: 0).then((_) {
      _glowController.reverse();
    });
  }

  /// Detener el glow continuo
  void stopGlow() {
    _glowController.stop();
  }

  /// Limpiar recursos del glow animation
  void disposeGlowAnimation() {
    _glowController.dispose();
  }

  /// Crear BoxShadow para efecto de glow
  /// 
  /// [color] color base del glow
  /// [intensity] intensidad del glow (0.0 a 1.0)
  /// [baseBlur] blur radius base
  /// [baseSpread] spread radius base
  BoxShadow createGlowShadow({
    required Color color,
    double intensity = 1.0,
    double baseBlur = 10,
    double baseSpread = 2,
  }) {
    final value = glowAnimation.value * intensity;
    return BoxShadow(
      color: color.withAlpha((255 * value * 0.6).toInt()),
      blurRadius: baseBlur + (value * 20),
      spreadRadius: baseSpread + (value * 4),
    );
  }
}
