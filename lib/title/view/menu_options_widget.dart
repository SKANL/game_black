/*
 * ============================================================================
 * ARCHIVO DEPRECADO - NO USAR
 * ============================================================================
 * Este archivo ha sido reemplazado por: animated_menu_option.dart
 * 
 * Razón: El nuevo sistema incluye animaciones individuales por opción:
 * - INICIAR: Barra de progreso, crecimiento en escala, resplandor
 * - SINCRONIZAR: Texto fantasma orbital, fusión visual
 * - CALIBRAR: Distorsión horizontal, cambio de color naranja, flicker
 * - DESCONECTAR: Fade gradual con temporizador
 * - Sistema de controladores de animación independientes
 * 
 * ELIMINAR MANUALMENTE EN EL FUTURO cuando se confirme estabilidad
 * ============================================================================
 */

/*
import 'package:dark_echo/title/cubit/title_cubit.dart';
import 'package:dark_echo/title/cubit/title_state.dart';
import 'package:dark_echo/title/game/menu_game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Widget que renderiza las 4 opciones del menú mental
/// Cada opción tiene una interacción "armada" única
class MenuOptionsWidget extends StatefulWidget {
  final MenuGame gameWidget;
  final MenuOption? hoveredOption;

  const MenuOptionsWidget({
    required this.gameWidget,
    this.hoveredOption,
    super.key,
  });

  @override
  State<MenuOptionsWidget> createState() => _MenuOptionsWidgetState();
}

class _MenuOptionsWidgetState extends State<MenuOptionsWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TitleCubit, TitleState>(
      builder: (context, state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 20,
          children: [
            _buildInitiateOption(context, state),
            _buildSynchronizeOption(context, state),
            _buildCalibrateOption(context, state),
            _buildDisconnectOption(context, state),
          ],
        );
      },
    );
  }

  /// INICIAR PROTOCOLO: El "Grito de Ruptura"
  Widget _buildInitiateOption(BuildContext context, TitleState state) {
    final isHovered = widget.hoveredOption == MenuOption.initiate;
    
    return AnimatedDefaultTextStyle(
      duration: const Duration(milliseconds: 200),
      style: TextStyle(
        color: isHovered ? const Color(0xFFFFFFFF) : const Color(0xFF00FFFF),
        fontSize: isHovered ? 18 : 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 2,
        fontFamily: 'RobotoMono',
      ),
      child: Text('[ INICIAR PROTOCOLO ]'),
    );
  }

  /// SINCRONIZAR ECO: "Ecos Narrativos"
  Widget _buildSynchronizeOption(BuildContext context, TitleState state) {
    final isHovered = widget.hoveredOption == MenuOption.synchronize;
    
    return AnimatedDefaultTextStyle(
      duration: const Duration(milliseconds: 200),
      style: TextStyle(
        color: isHovered ? const Color(0xFFFFFFFF) : const Color(0xFF00FFFF),
        fontSize: isHovered ? 18 : 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 2,
        fontFamily: 'RobotoMono',
      ),
      child: Text('[ SINCRONIZAR ECO ]'),
    );
  }

  /// CALIBRAR NEURAL: La lucha contra el Caos
  Widget _buildCalibrateOption(BuildContext context, TitleState state) {
    final isHovered = widget.hoveredOption == MenuOption.calibrate;
    
    return AnimatedDefaultTextStyle(
      duration: const Duration(milliseconds: 200),
      style: TextStyle(
        color: isHovered ? const Color(0xFFFFFFFF) : const Color(0xFF00FFFF),
        fontSize: isHovered ? 18 : 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 2,
        fontFamily: 'RobotoMono',
      ),
      child: Text('[ CALIBRAR NEURAL ]'),
    );
  }

  /// DESCONECTAR: El Colapso
  Widget _buildDisconnectOption(BuildContext context, TitleState state) {
    final isHovered = widget.hoveredOption == MenuOption.disconnect;
    
    return AnimatedDefaultTextStyle(
      duration: const Duration(milliseconds: 200),
      style: TextStyle(
        color: isHovered ? const Color(0xFFB0B0B0) : const Color(0xFF00FFFF),
        fontSize: isHovered ? 18 : 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 2,
        fontFamily: 'RobotoMono',
      ),
      child: Text('[ DESCONECTAR ]'),
    );
  }
}
*/
