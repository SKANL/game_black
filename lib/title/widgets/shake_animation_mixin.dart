import 'package:flutter/material.dart';

/// Mixin reutilizable para animaciones de shake/vibración
/// 
/// Proporciona un AnimationController y una Animation<Offset> para efectos
/// de vibración horizontal o vertical. Útil para efectos de error, énfasis
/// o feedback visual.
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
///     with SingleTickerProviderStateMixin, ShakeAnimationMixin {
///   
///   @override
///   void initState() {
///     super.initState();
///     initializeShakeAnimation(vsync: this);
///   }
///   
///   @override
///   Widget build(BuildContext context) {
///     return AnimatedBuilder(
///       animation: shakeAnimation,
///       builder: (context, child) {
///         return Transform.translate(
///           offset: shakeAnimation.value,
///           child: child,
///         );
///       },
///       child: const Text('Shakeable Text'),
///     );
///   }
///   
///   void _onButtonPressed() {
///     triggerShake();
///   }
/// }
/// ```
mixin ShakeAnimationMixin<T extends StatefulWidget> on State<T>, 
    TickerProviderStateMixin<T> {
  late AnimationController _shakeController;
  late Animation<Offset> _shakeAnimation;

  /// Controlador de animación de shake
  AnimationController get shakeController => _shakeController;

  /// Animación de shake (Offset)
  Animation<Offset> get shakeAnimation => _shakeAnimation;

  /// Inicializar la animación de shake
  /// 
  /// Debe ser llamado en initState() del widget que usa este mixin.
  /// 
  /// [vsync] debe ser el State que implementa TickerProviderStateMixin
  /// [duration] duración del shake
  /// [amplitude] amplitud horizontal del shake
  void initializeShakeAnimation({
    required TickerProvider vsync,
    Duration duration = const Duration(milliseconds: 100),
    double amplitude = 5.0,
  }) {
    _shakeController = AnimationController(
      duration: duration,
      vsync: vsync,
    );

    _shakeAnimation = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween<Offset>(
          begin: Offset.zero,
          end: Offset(amplitude, 0),
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 25,
      ),
      TweenSequenceItem(
        tween: Tween<Offset>(
          begin: Offset(amplitude, 0),
          end: Offset(-amplitude, 0),
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<Offset>(
          begin: Offset(-amplitude, 0),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 25,
      ),
    ]).animate(_shakeController);
  }

  /// Disparar el efecto de shake
  void triggerShake() {
    _shakeController.forward(from: 0);
  }

  /// Limpiar recursos del shake animation
  void disposeShakeAnimation() {
    _shakeController.dispose();
  }
}
