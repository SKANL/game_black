import 'package:dark_echo/game/view/game_page.dart';
import 'package:dark_echo/title/cubit/title_cubit.dart';
import 'package:dark_echo/title/cubit/title_state.dart';
import 'package:dark_echo/title/game/game.dart';
import 'package:dark_echo/title/services/services.dart';
import 'package:dark_echo/title/view/animated_menu_option.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Página de título mejorada: "La Mente Focalizada" con efectos avanzados
class TitlePageAdvanced extends StatefulWidget {
  /// Servicio de haptic feedback (inyección de dependencias)
  final HapticFeedbackService? hapticService;
  
  const TitlePageAdvanced({
    this.hapticService,
    super.key,
  });

  @override
  State<TitlePageAdvanced> createState() => _TitlePageAdvancedState();
}

class _TitlePageAdvancedState extends State<TitlePageAdvanced> {
  late MenuGameAdvanced gameWidget;
  late HapticFeedbackService hapticService;
  
  @override
  void initState() {
    super.initState();
    gameWidget = MenuGameAdvanced();
    hapticService = widget.hapticService ?? HapticFeedbackService();
  }

  @override
  void dispose() {
    gameWidget.removeFromParent();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TitleCubit(),
      child: _TitleViewAdvanced(
        gameWidget: gameWidget,
        hapticService: hapticService,
      ),
    );
  }
}

class _TitleViewAdvanced extends StatefulWidget {
  final MenuGameAdvanced gameWidget;
  final HapticFeedbackService hapticService;

  const _TitleViewAdvanced({
    required this.gameWidget,
    required this.hapticService,
  });

  @override
  State<_TitleViewAdvanced> createState() => _TitleViewAdvancedState();
}

class _TitleViewAdvancedState extends State<_TitleViewAdvanced>
    with TickerProviderStateMixin {
  late TitleCubit cubit;
  MenuOption? hoveredOption;
  double armProgress = 0.0;
  
  late AnimationController _fadeController;
  late AnimationController _pulseController;
  late AnimationController _glowController;
  late Animation<double> _pulseAnimation;
  
  // Detección de velocidad de gesto
  late Stopwatch _gestureStopwatch;

  @override
  void initState() {
    super.initState();
    cubit = context.read<TitleCubit>();
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    
    _glowController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);
    
    _pulseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    
    _gestureStopwatch = Stopwatch();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _pulseController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  void _onLongPressStart(LongPressStartDetails details) {
    _gestureStopwatch.reset();
    _gestureStopwatch.start();
    
    // Haptic feedback al iniciar focus
    widget.hapticService.focusStart();
    
    cubit.focusMenu();
    widget.gameWidget.setMenuState(MenuState.focus);
    widget.gameWidget.updateFocusPoint(
      Vector2(details.globalPosition.dx, details.globalPosition.dy),
    );
    
    // Efecto visual inicial
    _pulseController.forward(from: 0);
  }

  void _onLongPressMoveUpdate(LongPressMoveUpdateDetails details) {
    // Actualizar posición del punto de enfoque
    widget.gameWidget.updateFocusPoint(
      Vector2(details.globalPosition.dx, details.globalPosition.dy),
    );

    // Detectar opción sobre la que está el dedo
    final option = _getOptionAtPosition(details.localPosition);
    
    if (option != hoveredOption) {
      // Cambio de opción: resetear progreso
      _gestureStopwatch.reset();
      _gestureStopwatch.start();
      
      setState(() {
        hoveredOption = option;
        armProgress = 0.0;
      });
      
      if (option != null) {
        // Haptic feedback al detectar nueva opción
        widget.hapticService.optionHovered();
        
        cubit.startArming(option);
        widget.gameWidget.setMenuState(MenuState.selecting);
        
        // Efectos especiales por opción (una sola vez al empezar)
        _applyOptionEffects(option, details.globalPosition);
      }
    } else if (option == hoveredOption && hoveredOption != null) {
      // Misma opción: aumentar progreso basado en tiempo
      final elapsed = _gestureStopwatch.elapsedMilliseconds / 1000.0;
      final previousProgress = armProgress;
      
      setState(() {
        armProgress = (elapsed / 2.0).clamp(0.0, 1.0); // 2 segundos para completar
      });
      cubit.updateArmProgress(armProgress);
      
      // Haptic feedback durante el armado
      widget.hapticService.optionArming(hoveredOption!, armProgress);
      
      // Aplicar efectos continuos cada cierto progreso
      if (armProgress > 0.3 && previousProgress <= 0.3) {
        _applyOptionEffects(hoveredOption!, details.globalPosition);
      }
    }
  }

  void _onLongPressEnd(LongPressEndDetails details) {
    _gestureStopwatch.stop();
    
    if (hoveredOption != null && armProgress > 0.5) {
      // Selección confirmada
      widget.hapticService.optionConfirmed(hoveredOption!);
      cubit.selectOption(hoveredOption!);
      _navigateToOption(hoveredOption!);
    } else {
      // Cancelación
      widget.hapticService.focusCancel();
      widget.gameWidget.setMenuState(MenuState.chaos);
      cubit.resetToInitial();
    }
    
    setState(() {
      hoveredOption = null;
      armProgress = 0.0;
    });
  }

  void _applyOptionEffects(MenuOption option, Offset position) {
    final point = Vector2(position.dx, position.dy);
    
    switch (option) {
      case MenuOption.initiate:
        // Efecto de pulso
        widget.gameWidget.createPulseEffect(point, 0.5);
      case MenuOption.synchronize:
        // Efecto de vórtice
        widget.gameWidget.createPulseEffect(point, 0.3);
      case MenuOption.calibrate:
        // Efecto de glitch
        widget.gameWidget.createGlitchEffect(point);
      case MenuOption.disconnect:
        // Efecto de colapso
        widget.gameWidget.createCollapseEffect(point);
    }
  }

  MenuOption? _getOptionAtPosition(Offset position) {
    final screenHeight = MediaQuery.of(context).size.height;
    final centerY = screenHeight / 2;
    
    const optionHeight = 50.0;
    const spacing = 30.0;
    const totalHeight = optionHeight + spacing;
    
    final yPosition = position.dy;
    
    // Opción 1
    final option1Y = centerY - 1.5 * totalHeight;
    if ((yPosition - option1Y).abs() < optionHeight / 2) {
      return MenuOption.initiate;
    }
    
    // Opción 2
    final option2Y = centerY - 0.5 * totalHeight;
    if ((yPosition - option2Y).abs() < optionHeight / 2) {
      return MenuOption.synchronize;
    }
    
    // Opción 3
    final option3Y = centerY + 0.5 * totalHeight;
    if ((yPosition - option3Y).abs() < optionHeight / 2) {
      return MenuOption.calibrate;
    }
    
    // Opción 4
    final option4Y = centerY + 1.5 * totalHeight;
    if ((yPosition - option4Y).abs() < optionHeight / 2) {
      return MenuOption.disconnect;
    }
    
    return null;
  }

  void _navigateToOption(MenuOption option) {
    widget.gameWidget.setMenuState(MenuState.chaos);
    
    switch (option) {
      case MenuOption.initiate:
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(builder: (_) => const GamePage()),
        );
      case MenuOption.synchronize:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Multiplayer - Coming Soon')),
        );
        cubit.resetToInitial();
      case MenuOption.calibrate:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Settings - Coming Soon')),
        );
        cubit.resetToInitial();
      case MenuOption.disconnect:
        Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFocused = context.select<TitleCubit, bool>(
      (cubit) => cubit.state is MenuFocused || cubit.state is OptionArming,
    );

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: const Color(0xFF000000),
        body: Stack(
          children: [
            // Capa de fondo: Sistema de partículas mejorado
            GameWidget(game: widget.gameWidget),

            // Capa de overlay con glow
            if (isFocused)
              AnimatedBuilder(
                animation: _glowController,
                builder: (context, child) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: Alignment(
                          (MediaQuery.of(context).size.width / 2 - 960) / 960,
                          (MediaQuery.of(context).size.height / 2 - 540) / 540,
                        ),
                        radius: 1.0 + _glowController.value * 0.2,
                        colors: [
                          const Color(0xFF00FFFF).withAlpha(
                            (50 * _glowController.value).toInt(),
                          ),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  );
                },
              ),

            // Capa superior: Interfaz Flutter
            GestureDetector(
              onLongPressStart: _onLongPressStart,
              onLongPressMoveUpdate: _onLongPressMoveUpdate,
              onLongPressEnd: _onLongPressEnd,
              child: Container(
                color: Colors.transparent,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Instrucción con animación de pulso
                      AnimatedBuilder(
                        animation: _pulseAnimation,
                        builder: (context, child) {
                          return AnimatedOpacity(
                            opacity: isFocused
                                ? 0.0
                                : 1.0 - (_pulseAnimation.value * 0.3),
                            duration: const Duration(milliseconds: 500),
                            child: child,
                          );
                        },
                        child: Text(
                          'MANTÉN PARA ENFOCAR',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: const Color(0xFFB0B0B0),
                            fontFamily: 'RobotoMono',
                            fontSize: 14,
                            letterSpacing: 2,
                            shadows: [
                              Shadow(
                                color: const Color(0xFFB0B0B0)
                                    .withAlpha((100 * _pulseAnimation.value).toInt()),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Menú de opciones
                      if (isFocused) _buildMenuOptions(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuOptions() {
    return AnimatedOpacity(
      opacity: 1.0,
      duration: const Duration(milliseconds: 500),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 30,
        children: MenuOption.values
            .map(
              (option) => AnimatedMenuOptionWidget(
                option: option,
                isHovered: hoveredOption == option,
                armProgress: hoveredOption == option ? armProgress : 0.0,
                onTap: () {},
              ),
            )
            .toList(),
      ),
    );
  }
}
