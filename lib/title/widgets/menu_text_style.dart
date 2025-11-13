import 'package:flutter/material.dart';

/// Estilos de texto reutilizables para el menú del Proyecto Casandra
/// Sigue el patrón de widgets reutilizables del Very Good Game Template
class MenuTextStyles {
  MenuTextStyles._();
  
  /// Color base del texto: Cyan tecnológico del Proyecto Casandra
  static const Color normalColor = Color(0xFF00FFFF);
  
  /// Color hover: Blanco brillante del enfoque mental
  static const Color hoverColor = Color(0xFFFFFFFF);
  
  /// Color de advertencia: Gris del estado de desconexión
  static const Color warningColor = Color(0xFFB0B0B0);
  
  /// Color de peligro: Rojo de resonancia inestable
  static const Color dangerColor = Color(0xFFFF0000);
  
  /// Color de alerta: Naranja de sobrecarga neural
  static const Color alertColor = Color(0xFFFF4500);
  
  /// Estilo base para texto de menú
  static TextStyle baseStyle({
    Color color = normalColor,
    double fontSize = 16,
    bool isHovered = false,
  }) {
    return TextStyle(
      color: isHovered ? hoverColor : color,
      fontSize: isHovered ? fontSize + 2 : fontSize,
      fontWeight: FontWeight.bold,
      letterSpacing: 3,
      fontFamily: 'RobotoMono',
    );
  }
  
  /// Estilo para instrucciones generales
  static TextStyle instructionStyle({
    double opacity = 1.0,
  }) {
    return TextStyle(
      color: warningColor.withOpacity(opacity),
      fontFamily: 'RobotoMono',
      fontSize: 14,
      letterSpacing: 2,
    );
  }
  
  /// Crear shadow para texto con glow
  static List<Shadow> glowShadow({
    required Color color,
    double blurRadius = 10,
    double opacity = 1.0,
  }) {
    return [
      Shadow(
        color: color.withOpacity(opacity),
        blurRadius: blurRadius,
      ),
    ];
  }
  
  /// Crear múltiples shadows para efecto de fusión
  static List<Shadow> fusionShadow({
    required double intensity,
  }) {
    return [
      Shadow(
        color: const Color(0xFFFFFFFF),
        blurRadius: 15 * intensity,
      ),
      Shadow(
        color: normalColor,
        blurRadius: 10 * intensity,
      ),
    ];
  }
}
