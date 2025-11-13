/*
 * ============================================================================
 * ARCHIVO DEPRECADO - NO USAR
 * ============================================================================
 * Este archivo ha sido reemplazado por: menu_game_advanced.dart
 * 
 * Razón: El nuevo sistema incluye efectos avanzados:
 * - Campos de vórtice (VortexField)
 * - Efectos de onda y pulso
 * - Sistema de colapso de partículas
 * - Efectos de glitch
 * - Física mejorada con interpolación suave
 * 
 * ELIMINAR MANUALMENTE EN EL FUTURO cuando se confirme estabilidad
 * ============================================================================
 */

/*
import 'dart:math';
import 'package:dark_echo/title/game/noise_particle.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

/// Estados del menú mental
enum MenuState {
  chaos, // Estado pasivo: caos
  focus, // Estado de enfoque: menú visible
  selecting, // Seleccionando una opción
}

/// Juego Flame que renderiza el "Mar de Ruido" y particulas de caos
class MenuGame extends FlameGame {
  late List<NoiseParticle> particles = [];
  MenuState _state = MenuState.chaos;
  Vector2 focusPoint = Vector2.zero();
  double repelStrength = 0.0;
  
  // Callbacks para comunicación con Flutter
  void Function(MenuState)? onStateChanged;

  MenuGame() : super();

  @override
  Color backgroundColor() => const Color(0xFF000000); // Negro Absoluto

  @override
  Future<void> onLoad() async {
    super.onLoad();
    
    // Crear el "Mar de Ruido": ~500 partículas
    final random = Random();
    for (int i = 0; i < 500; i++) {
      final particle = NoiseParticle(
        position: Vector2(
          random.nextDouble() * 1920,
          random.nextDouble() * 1080,
        ),
        radius: 2.0 + random.nextDouble() * 3.0,
      );
      add(particle);
      particles.add(particle);
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Transición suave del repel strength
    if (_state == MenuState.focus) {
      repelStrength = (repelStrength + 8.0 * dt).clamp(0.0, 15.0);
    } else {
      repelStrength = (repelStrength - 12.0 * dt).clamp(0.0, 15.0);
    }

    // Actualizar todas las partículas con el punto de enfoque
    for (final particle in particles) {
      if (repelStrength > 0.1) {
        particle.repel(focusPoint, repelStrength);
      } else {
        particle.stopRepelling();
      }
    }
  }

  /// Cambiar el estado del menú
  void setMenuState(MenuState state) {
    if (_state != state) {
      _state = state;
      onStateChanged?.call(state);
    }
  }

  /// Actualizar el punto de enfoque (donde está el dedo)
  void updateFocusPoint(Vector2 globalPosition) {
    focusPoint = globalPosition;
  }

  /// Obtener el estado actual
  MenuState get state => _state;
}
*/
