import 'package:flutter/material.dart';

/// Mixin reutilizable para animaciones de pulso
/// 
/// Proporciona un AnimationController configurado y una Animation<double>
/// para efectos de pulsación continua. Útil para efectos de brillo, escala,
/// o cualquier animación que se repita indefinidamente.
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
///     with SingleTickerProviderStateMixin, PulseAnimationMixin {
///   
///   @override
///   void initState() {
///     super.initState();
///     initializePulseAnimation(
///       vsync: this,
///       duration: const Duration(milliseconds: 1500),
///     );
///   }
///   
///   @override
///   Widget build(BuildContext context) {
///     return AnimatedBuilder(
///       animation: pulseAnimation,
///       builder: (context, child) {
///         return Opacity(
///           opacity: 0.5 + (pulseAnimation.value * 0.5),
///           child: child,
///         );
///       },
///       child: const Text('Pulsating Text'),
///     );
///   }
/// }
/// ```
mixin PulseAnimationMixin<T extends StatefulWidget> on State<T>, TickerProviderStateMixin<T> {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  /// Controlador de animación de pulso
  AnimationController get pulseController => _pulseController;

  /// Animación de pulso (0.0 a 1.0)
  Animation<double> get pulseAnimation => _pulseAnimation;

  /// Inicializar la animación de pulso
  /// 
  /// Debe ser llamado en initState() del widget que usa este mixin.
  /// 
  /// [vsync] debe ser el State que implementa TickerProviderStateMixin
  /// [duration] duración de un ciclo completo de pulso
  /// [curve] curva de animación (por defecto: easeInOut)
  void initializePulseAnimation({
    required TickerProvider vsync,
    Duration duration = const Duration(milliseconds: 1500),
    Curve curve = Curves.easeInOut,
  }) {
    _pulseController = AnimationController(
      duration: duration,
      vsync: vsync,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: curve),
    );
  }

  /// Disponer el controlador de animación
  /// 
  /// Debe ser llamado en dispose() del widget.
  void disposePulseAnimation() {
    _pulseController.dispose();
  }
}
