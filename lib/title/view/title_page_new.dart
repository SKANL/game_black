// ============================================================================
// ARCHIVO DEPRECADO - NO USAR
// ============================================================================
// Este archivo contiene la implementación ANTIGUA del menú de título.
// Ha sido reemplazado por title_page_advanced.dart que implementa:
// - Sistema de partículas mejorado con física realista
// - Animaciones avanzadas por opción
// - Efectos visuales dinámicos (vórtices, ondas, glitch)
// - Haptic feedback
// - Shaders y distorsiones
// 
// Para mantener compatibilidad, title_page.dart ahora exporta 
// title_page_advanced.dart
//
// ELIMINAR MANUALMENTE EN EL FUTURO
// ============================================================================

/*
import 'package:dark_echo/game/view/game_page.dart';
import 'package:dark_echo/title/cubit/title_cubit.dart';
import 'package:dark_echo/title/cubit/title_state.dart';
import 'package:dark_echo/title/game/menu_game.dart';
import 'package:dark_echo/title/view/menu_options_widget.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Página de título: "La Mente Focalizada"
/// El jugador debe mantener presionado para enfocar su mente,
/// luego "armar" cada opción con gestos únicos.
class TitlePageNew extends StatefulWidget {
  const TitlePageNew({super.key});

  @override
  State<TitlePageNew> createState() => _TitlePageNewState();
}

class _TitlePageNewState extends State<TitlePageNew> {
  late MenuGame gameWidget;
  
  @override
  void initState() {
    super.initState();
    gameWidget = MenuGame();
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
      child: _TitleView(gameWidget: gameWidget),
    );
  }
}

class _TitleView extends StatefulWidget {
  final MenuGame gameWidget;

  const _TitleView({required this.gameWidget});

  @override
  State<_TitleView> createState() => _TitleViewState();
}

class _TitleViewState extends State<_TitleView> {
  late TitleCubit cubit;
  MenuOption? hoveredOption;
  late List<MenuOptionBounds> optionBounds;

  @override
  void initState() {
    super.initState();
    cubit = context.read<TitleCubit>();
    optionBounds = [];
  }

  void _onLongPressStart(LongPressStartDetails details) {
    cubit.focusMenu();
    widget.gameWidget.setMenuState(MenuState.focus);
  }

  void _onLongPressMoveUpdate(LongPressMoveUpdateDetails details) {
    // Actualizar punto de enfoque en el juego
    widget.gameWidget.updateFocusPoint(
      Vector2(details.globalPosition.dx, details.globalPosition.dy),
    );

    // Detectar sobre qué opción está el dedo
    final option = _getOptionAtPosition(details.localPosition);
    
    if (option != hoveredOption) {
      setState(() => hoveredOption = option);
      if (option != null) {
        cubit.startArming(option);
      }
    }
  }

  void _onLongPressEnd(LongPressEndDetails details) {
    if (hoveredOption != null) {
      cubit.selectOption(hoveredOption!);
      _navigateToOption(hoveredOption!);
    } else {
      widget.gameWidget.setMenuState(MenuState.chaos);
      cubit.resetToInitial();
    }
    setState(() => hoveredOption = null);
  }

  MenuOption? _getOptionAtPosition(Offset position) {
    // Detectar sobre qué opción está la posición del dedo
    // Las opciones están centradas en la pantalla
    // Aproximadamente a estos rangos Y (en pantalla de ~800x600):
    // Opción 1 (INICIAR): ~220-260
    // Opción 2 (SINCRONIZAR): ~280-320
    // Opción 3 (CALIBRAR): ~340-380
    // Opción 4 (DESCONECTAR): ~400-440
    
    final screenHeight = MediaQuery.of(context).size.height;
    final centerY = screenHeight / 2;
    
    // Cada opción ocupa aproximadamente 40px en altura + 20px espaciado
    // Offset desde el centro: -60, 0, +60, +120
    const optionHeight = 40.0;
    const spacing = 20.0;
    const totalSpacing = optionHeight + spacing;
    
    final yPosition = position.dy;
    
    // Primera opción: centrada -120px
    final option1Y = centerY - 1.5 * totalSpacing;
    if ((yPosition - option1Y).abs() < optionHeight / 2) {
      return MenuOption.initiate;
    }
    
    // Segunda opción: centrada -40px
    final option2Y = centerY - 0.5 * totalSpacing;
    if ((yPosition - option2Y).abs() < optionHeight / 2) {
      return MenuOption.synchronize;
    }
    
    // Tercera opción: centrada +40px
    final option3Y = centerY + 0.5 * totalSpacing;
    if ((yPosition - option3Y).abs() < optionHeight / 2) {
      return MenuOption.calibrate;
    }
    
    // Cuarta opción: centrada +120px
    final option4Y = centerY + 1.5 * totalSpacing;
    if ((yPosition - option4Y).abs() < optionHeight / 2) {
      return MenuOption.disconnect;
    }
    
    return null;
  }

  void _navigateToOption(MenuOption option) {
    widget.gameWidget.setMenuState(MenuState.chaos);
    
    switch (option) {
      case MenuOption.initiate:
        // Navegar a GamePage (Story Mode)
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(builder: (_) => const GamePage()),
        );
      case MenuOption.synchronize:
        // TODO: Navegar a MultiplayerPage
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Multiplayer - Coming Soon')),
        );
        cubit.resetToInitial();
      case MenuOption.calibrate:
        // TODO: Navegar a SettingsPage
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Settings - Coming Soon')),
        );
        cubit.resetToInitial();
      case MenuOption.disconnect:
        // Salir de la aplicación
        Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFocused = context.select<TitleCubit, bool>(
      (cubit) => cubit.state is MenuFocused || cubit.state is OptionArming,
    );

    return WillPopScope(
      onWillPop: () async => false, // Prevenir atrás accidental
      child: Scaffold(
        backgroundColor: const Color(0xFF000000),
        body: Stack(
          children: [
            // Capa de fondo: Mar de Ruido (Flame)
            GameWidget(game: widget.gameWidget),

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
                      // Instrucción inicial
                      AnimatedOpacity(
                        opacity: isFocused ? 0.0 : 1.0,
                        duration: const Duration(milliseconds: 500),
                        child: Text(
                          '[ MANTÉN PARA ENFOCAR ]',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: const Color(0xFFB0B0B0), // Gris Clínico
                            fontFamily: 'RobotoMono',
                            fontSize: 14,
                            letterSpacing: 2,
                          ),
                        ),
                      ),

                      // Menú de opciones (visible solo cuando está enfocado)
                      if (isFocused)
                        AnimatedOpacity(
                          opacity: isFocused ? 1.0 : 0.0,
                          duration: const Duration(milliseconds: 500),
                          child: MenuOptionsWidget(
                            gameWidget: widget.gameWidget,
                            hoveredOption: hoveredOption,
                          ),
                        ),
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
}

/// Clase auxiliar para almacenar los límites de cada opción
class MenuOptionBounds {
  final MenuOption option;
  final Rect bounds;

  MenuOptionBounds({required this.option, required this.bounds});
}
*/

