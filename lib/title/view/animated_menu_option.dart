import 'dart:math';
import 'dart:ui';

import 'package:dark_echo/title/cubit/title_state.dart';
import 'package:flutter/material.dart';

/// Widget de opción de menú mejorado con animaciones complejas
/// Sigue patrón de composición del Very Good Game Template
class AnimatedMenuOptionWidget extends StatefulWidget {
  final MenuOption option;
  final bool isHovered;
  final double armProgress;
  final VoidCallback onTap;
  final Color normalColor;
  final Color hoverColor;
  
  const AnimatedMenuOptionWidget({
    required this.option,
    required this.isHovered,
    required this.armProgress,
    required this.onTap,
    this.normalColor = const Color(0xFF00FFFF),
    this.hoverColor = const Color(0xFFFFFFFF),
    super.key,
  });

  @override
  State<AnimatedMenuOptionWidget> createState() =>
      _AnimatedMenuOptionWidgetState();
}

class _AnimatedMenuOptionWidgetState extends State<AnimatedMenuOptionWidget>
    with TickerProviderStateMixin {
  late AnimationController _shakeController;
  late AnimationController _scaleController;
  late AnimationController _glitchController;
  late Animation<double> _shakeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    
    _glitchController = AnimationController(
      duration: const Duration(milliseconds: 50),
      vsync: this,
    )..repeat(reverse: true);
    
    _shakeAnimation = Tween<double>(begin: 0, end: 5).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticOut),
    );
    
    _scaleAnimation = Tween<double>(begin: 1, end: 1.2).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOutBack),
    );
  }

  @override
  void didUpdateWidget(AnimatedMenuOptionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    if (widget.isHovered && !oldWidget.isHovered) {
      _scaleController.forward();
    } else if (!widget.isHovered && oldWidget.isHovered) {
      _scaleController.reverse();
    }
    
    if (widget.armProgress > 0.3 && oldWidget.armProgress <= 0.3) {
      _triggerShake();
    }
  }

  void _triggerShake() {
    _shakeController.forward(from: 0);
  }

  @override
  void dispose() {
    _shakeController.dispose();
    _scaleController.dispose();
    _glitchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _shakeAnimation,
        _scaleAnimation,
        _glitchController,
      ]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_shakeAnimation.value, 0),
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: _buildOptionContent(),
          ),
        );
      },
    );
  }

  Widget _buildOptionContent() {
    switch (widget.option) {
      case MenuOption.initiate:
        return _buildInitiateOption();
      case MenuOption.synchronize:
        return _buildSynchronizeOption();
      case MenuOption.calibrate:
        return _buildCalibrateOption();
      case MenuOption.disconnect:
        return _buildDisconnectOption();
    }
  }
  
  /// Obtiene el label según la opción (reutilizable)
  String _getOptionLabel() {
    switch (widget.option) {
      case MenuOption.initiate:
        return 'INICIAR PROTOCOLO';
      case MenuOption.synchronize:
        return 'SINCRONIZAR ECO';
      case MenuOption.calibrate:
        return 'CALIBRAR NEURAL';
      case MenuOption.disconnect:
        return 'DESCONECTAR';
    }
  }

  /// INICIAR PROTOCOLO: Vibración y carga con glow rojo dramático
  Widget _buildInitiateOption() {
    // Calcular intensidad del glow rojo cuando armProgress > 0.5
    final redGlowIntensity = widget.armProgress > 0.5 
        ? (widget.armProgress - 0.5) * 2.0 
        : 0.0;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: widget.isHovered
              ? widget.hoverColor
              : widget.normalColor,
          width: 2,
        ),
        boxShadow: widget.isHovered || redGlowIntensity > 0
            ? [
                BoxShadow(
                  color: redGlowIntensity > 0 
                      ? Color.lerp(
                          const Color(0xFF00FFFF),
                          const Color(0xFFFF0000),
                          redGlowIntensity,
                        )!.withAlpha((150 * (1.0 + redGlowIntensity)).toInt())
                      : const Color(0xFF00FFFF).withAlpha(100),
                  blurRadius: 10 + (redGlowIntensity * 20),
                  spreadRadius: 2 + (redGlowIntensity * 4),
                ),
              ]
            : null,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Barra de progreso detrás CON GRADIENTE
          if (widget.armProgress > 0)
            Positioned.fill(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: 260 * widget.armProgress,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF00FFFF).withAlpha((100 * widget.armProgress).toInt()),
                        redGlowIntensity > 0
                            ? const Color(0xFFFF0000).withAlpha((150 * redGlowIntensity).toInt())
                            : const Color(0xFF00FFFF).withAlpha((50 * widget.armProgress).toInt()),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          // Texto con escala creciente
          Transform.scale(
            scale: 1.0 + (widget.armProgress * 0.15), // Crece hasta 15%
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                color: widget.isHovered
                    ? widget.hoverColor
                    : widget.normalColor,
                fontSize: widget.isHovered ? 18 : 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
                fontFamily: 'RobotoMono',
                shadows: redGlowIntensity > 0 
                    ? [
                        Shadow(
                          color: const Color(0xFFFF0000),
                          blurRadius: 10 * redGlowIntensity,
                        ),
                      ]
                    : null,
              ),
              child: Text(_getOptionLabel()),
            ),
          ),
        ],
      ),
    );
  }

  /// SINCRONIZAR ECO: Texto orbital con múltiples fantasmas
  Widget _buildSynchronizeOption() {
    // Calcular el radio orbital basado en armProgress
    final orbitalRadius = 20.0 + (widget.armProgress * 30.0);
    final orbitalSpeed = _glitchController.value * 6.28318; // 2*PI
    
    // Crear múltiples fantasmas orbitando
    final ghosts = <Widget>[];
    if (widget.isHovered || widget.armProgress > 0) {
      for (var i = 0; i < 3; i++) {
        final angle = orbitalSpeed + (i * 2.0944); // Separados 120 grados
        final opacity = 0.3 + (widget.armProgress * 0.4);
        
        ghosts.add(
          Transform.translate(
            offset: Offset(
              cos(angle) * orbitalRadius,
              sin(angle) * orbitalRadius,
            ),
            child: Text(
              _getOptionLabel(),
              style: TextStyle(
                color: widget.normalColor.withAlpha((255 * opacity * 0.4).toInt()),
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
                fontFamily: 'RobotoMono',
                shadows: [
                  Shadow(
                    color: const Color(0xFF00FFFF).withAlpha((100 * opacity).toInt()),
                    blurRadius: 5 + (widget.armProgress * 10),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    }
    
    return Stack(
      alignment: Alignment.center,
      children: [
        // Fantasmas orbitando
        ...ghosts,
        
        // Texto principal con fusión visual
        AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            color: widget.isHovered
                ? widget.hoverColor
                : widget.normalColor,
            fontSize: widget.isHovered ? 18 : 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
            fontFamily: 'RobotoMono',
            shadows: widget.armProgress > 0.7
                ? [
                    // Efecto de "fusión" cuando está casi listo
                    Shadow(
                      color: const Color(0xFFFFFFFF),
                      blurRadius: 15 * (widget.armProgress - 0.7) * 3.33,
                    ),
                    Shadow(
                      color: const Color(0xFF00FFFF),
                      blurRadius: 10 * (widget.armProgress - 0.7) * 3.33,
                    ),
                  ]
                : null,
          ),
          child: Text(_getOptionLabel()),
        ),
      ],
    );
  }

  /// CALIBRAR NEURAL: Glitch con distorsión horizontal DRAMÁTICA
  Widget _buildCalibrateOption() {
    // Distorsión horizontal caótica que aumenta con armProgress
    final glitchIntensity = 5.0 + (widget.armProgress * 20.0);
    final glitchOffset = sin(_glitchController.value * 12.56) * glitchIntensity;
    
    // Cambio gradual de cyan a naranja
    final colorTransition = widget.armProgress;
    final displayColor = Color.lerp(
      const Color(0xFF00FFFF), // Cyan Neural
      const Color(0xFFFF4500), // Naranja Agonía
      colorTransition,
    )!;
    
    // Flicker rápido y realista
    final flickerValue = sin(_glitchController.value * 31.4) * 0.5 + 0.5;
    final opacity = widget.armProgress > 0 
        ? 0.7 + (flickerValue * 0.3 * widget.armProgress)
        : 1.0;
    
    return Stack(
      children: [
        // Capas de glitch desplazadas
        if (widget.armProgress > 0.3) ...[
          Transform.translate(
            offset: Offset(-glitchOffset * 0.5, 0),
            child: Opacity(
              opacity: 0.3,
              child: Text(
                _getOptionLabel(),
                style: const TextStyle(
                  color: Color(0xFF00FFFF),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                  fontFamily: 'RobotoMono',
                ),
              ),
            ),
          ),
          Transform.translate(
            offset: Offset(glitchOffset * 0.5, 0),
            child: Opacity(
              opacity: 0.3,
              child: Text(
                _getOptionLabel(),
                style: const TextStyle(
                  color: Color(0xFFFF4500),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                  fontFamily: 'RobotoMono',
                ),
              ),
            ),
          ),
        ],
        
        // Texto principal con distorsión
        Transform.translate(
          offset: Offset(glitchOffset, 0),
          child: Opacity(
            opacity: opacity,
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 50), // Rápido para efecto flicker
              style: TextStyle(
                color: widget.isHovered ? widget.hoverColor : displayColor,
                fontSize: widget.isHovered ? 18 : 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
                fontFamily: 'RobotoMono',
                shadows: [
                  Shadow(
                    color: displayColor,
                    blurRadius: 5 + (widget.armProgress * 10),
                  ),
                ],
              ),
              child: Text(_getOptionLabel()),
            ),
          ),
        ),
      ],
    );
  }

  /// DESCONECTAR: Desvanecimiento gradual con efecto de vacío
  Widget _buildDisconnectOption() {
    // Fade gradual que comienza inmediatamente
    final fadeProgress = widget.armProgress;
    final opacity = 1.0 - (fadeProgress * 0.9); // Mantiene 10% mínimo hasta el final
    
    // Efecto de "alejamiento" (reducción de escala)
    final scale = 1.0 - (fadeProgress * 0.3);
    
    // Blur que aumenta con el fade
    final blurAmount = fadeProgress * 15.0;
    
    return Transform.scale(
      scale: scale,
      child: Stack(
        children: [
          // Texto con blur backdrop
          if (blurAmount > 0)
            ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: blurAmount,
                sigmaY: blurAmount,
              ),
              child: Opacity(
                opacity: opacity * 0.5,
                child: Text(
                  _getOptionLabel(),
                  style: const TextStyle(
                    color: Color(0xFFB0B0B0),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                    fontFamily: 'RobotoMono',
                  ),
                ),
              ),
            ),
          
          // Texto principal
          AnimatedOpacity(
            opacity: opacity,
            duration: const Duration(milliseconds: 100),
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                color: widget.isHovered
                    ? widget.hoverColor
                    : Color.lerp(
                        const Color(0xFFB0B0B0),
                        const Color(0xFF000000),
                        fadeProgress,
                      )!,
                fontSize: widget.isHovered ? 18 : 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 3 - (fadeProgress * 1.5), // Letras se acercan
                fontFamily: 'RobotoMono',
              ),
              child: Text(_getOptionLabel()),
            ),
          ),
        ],
      ),
    );
  }
}
