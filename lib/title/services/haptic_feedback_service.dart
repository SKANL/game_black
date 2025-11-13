import 'package:dark_echo/title/cubit/cubit.dart';
import 'package:flutter/services.dart';

/// Servicio de feedback háptico para la interfaz del título
/// 
/// Proporciona patrones de vibración específicos para cada tipo de interacción.
/// Sigue el patrón de inyección de dependencias de Very Good Game Template.
/// 
/// Uso:
/// ```dart
/// final hapticService = HapticFeedbackService();
/// hapticService.focusStart(); // Al iniciar focus
/// hapticService.optionHovered(MenuOption.initiate); // Al pasar sobre opción
/// ```
class HapticFeedbackService {
  /// Feedback al iniciar el focus (mantener presionado)
  Future<void> focusStart() async {
    await HapticFeedback.mediumImpact();
  }

  /// Feedback al soltar sin seleccionar
  Future<void> focusCancel() async {
    await HapticFeedback.lightImpact();
  }

  /// Feedback cuando se detecta hover sobre una opción
  Future<void> optionHovered() async {
    await HapticFeedback.selectionClick();
  }

  /// Feedback específico por opción durante el armado
  Future<void> optionArming(MenuOption option, double progress) async {
    switch (option) {
      case MenuOption.initiate:
        // INICIAR: Burst intenso al llegar al 50%
        if (progress >= 0.5 && progress < 0.52) {
          await HapticFeedback.heavyImpact();
        }
        
      case MenuOption.synchronize:
        // SINCRONIZAR: Double tap al 30% y 60%
        if ((progress >= 0.3 && progress < 0.32) ||
            (progress >= 0.6 && progress < 0.62)) {
          await HapticFeedback.mediumImpact();
        }
        
      case MenuOption.calibrate:
        // CALIBRAR: Vibración continua sutil cada 10%
        if (progress % 0.1 < 0.02) {
          await HapticFeedback.selectionClick();
        }
        
      case MenuOption.disconnect:
        // DESCONECTAR: Fade gradual (vibración más débil)
        if (progress >= 0.5 && progress < 0.52) {
          await HapticFeedback.lightImpact();
        }
    }
  }

  /// Feedback al confirmar selección
  Future<void> optionConfirmed(MenuOption option) async {
    // Patrón de confirmación: doble impacto
    await HapticFeedback.heavyImpact();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await HapticFeedback.mediumImpact();
  }

  /// Feedback para error o acción no disponible
  Future<void> error() async {
    // Triple tap rápido para indicar error
    for (var i = 0; i < 3; i++) {
      await HapticFeedback.lightImpact();
      await Future<void>.delayed(const Duration(milliseconds: 30));
    }
  }
}
