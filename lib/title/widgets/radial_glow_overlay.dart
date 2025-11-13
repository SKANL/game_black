import 'package:flutter/material.dart';

/// Widget reutilizable para overlay de resplandor radial
/// 
/// Renderiza un gradiente radial animado típicamente usado para efectos
/// de brillo o énfasis visual. Útil en juegos para resaltar puntos de interés
/// o crear atmósfera.
/// 
/// Uso:
/// ```dart
/// Stack(
///   children: [
///     // Contenido de fondo
///     GameWidget(game: myGame),
///     
///     // Overlay de glow
///     RadialGlowOverlay(
///       center: Alignment.center,
///       radius: 1.0,
///       color: const Color(0xFF00FFFF),
///       intensity: 0.5,
///     ),
///   ],
/// )
/// ```
class RadialGlowOverlay extends StatelessWidget {
  /// Centro del gradiente radial
  final Alignment center;
  
  /// Radio del gradiente (1.0 = llena el contenedor)
  final double radius;
  
  /// Color base del resplandor
  final Color color;
  
  /// Intensidad del resplandor (0.0 - 1.0)
  /// Controla la opacidad del color central
  final double intensity;
  
  /// Duración de la animación (si se usa con AnimationController)
  final Duration? animationDuration;

  const RadialGlowOverlay({
    this.center = Alignment.center,
    this.radius = 1.0,
    this.color = const Color(0xFF00FFFF),
    this.intensity = 0.5,
    this.animationDuration,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: center,
            radius: radius,
            colors: [
              color.withAlpha((255 * intensity).toInt()),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }
}

/// Widget animado de resplandor radial
/// 
/// Versión animada de RadialGlowOverlay que acepta un Animation<double>
/// para controlar la intensidad del resplandor dinámicamente.
/// 
/// Uso:
/// ```dart
/// class _MyState extends State<MyWidget> with SingleTickerProviderStateMixin {
///   late AnimationController _controller;
///   late Animation<double> _animation;
///   
///   @override
///   void initState() {
///     super.initState();
///     _controller = AnimationController(
///       duration: const Duration(seconds: 2),
///       vsync: this,
///     )..repeat(reverse: true);
///     
///     _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
///   }
///   
///   @override
///   Widget build(BuildContext context) {
///     return Stack(
///       children: [
///         MyContent(),
///         AnimatedRadialGlowOverlay(
///           animation: _animation,
///           color: const Color(0xFF00FFFF),
///           maxIntensity: 0.7,
///         ),
///       ],
///     );
///   }
/// }
/// ```
class AnimatedRadialGlowOverlay extends AnimatedWidget {
  /// Centro del gradiente radial
  final Alignment center;
  
  /// Radio base del gradiente
  final double baseRadius;
  
  /// Radio máximo del gradiente
  final double maxRadius;
  
  /// Color base del resplandor
  final Color color;
  
  /// Intensidad máxima del resplandor
  final double maxIntensity;

  const AnimatedRadialGlowOverlay({
    required Animation<double> animation,
    this.center = Alignment.center,
    this.baseRadius = 1.0,
    this.maxRadius = 1.2,
    this.color = const Color(0xFF00FFFF),
    this.maxIntensity = 0.5,
    super.key,
  }) : super(listenable: animation);

  Animation<double> get animation => listenable as Animation<double>;

  @override
  Widget build(BuildContext context) {
    final currentRadius = baseRadius + (animation.value * (maxRadius - baseRadius));
    final currentIntensity = maxIntensity * animation.value;
    
    return RadialGlowOverlay(
      center: center,
      radius: currentRadius,
      color: color,
      intensity: currentIntensity,
    );
  }
}
