/*
 * ============================================================================
 * ARCHIVO DEPRECADO - NO USAR
 * ============================================================================
 * Este archivo ha sido reemplazado por: noise_particle_advanced.dart
 * 
 * Razón: El nuevo sistema incluye física mejorada con:
 * - Atracción/repulsión vectorial
 * - Efectos de remolino (vortex)
 * - Rotación y pulsación
 * - Sistema de edad y vida útil
 * - Brillo y efectos visuales avanzados
 * 
 * ELIMINAR MANUALMENTE EN EL FUTURO cuando se confirme estabilidad
 * ============================================================================
 */

/*
import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

/// Partícula de ruido que representa el caos mental (Naranja Agonía)
class NoiseParticle extends CircleComponent {
  late double velocityX;
  late double velocityY;
  late double noiseX;
  late double noiseY;
  late double targetX;
  late double targetY;
  final Random random = Random();
  
  /// Si está siendo repelida por el punto de enfoque
  bool isBeingRepelled = false;
  double repelStrength = 0.0;

  NoiseParticle({
    required Vector2 position,
    required double radius,
  }) : super(
    position: position,
    radius: radius,
    paint: Paint()
      ..color = const Color(0xFFFF4500) // Naranja Agonía
      ..style = PaintingStyle.fill,
  );

  @override
  void onMount() {
    super.onMount();
    // Velocidad aleatoria inicial
    velocityX = (random.nextDouble() - 0.5) * 2;
    velocityY = (random.nextDouble() - 0.5) * 2;
    noiseX = position.x;
    noiseY = position.y;
    targetX = position.x;
    targetY = position.y;
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Movimiento caótico suave (Perlin-like con random walk)
    noiseX += (random.nextDouble() - 0.5) * 0.5;
    noiseY += (random.nextDouble() - 0.5) * 0.5;

    velocityX += sin(noiseX) * 0.02;
    velocityY += cos(noiseY) * 0.02;

    // Limitar velocidad
    velocityX = velocityX.clamp(-1.5, 1.5);
    velocityY = velocityY.clamp(-1.5, 1.5);

    // Si está siendo repelida, aplicar fuerza opuesta
    if (isBeingRepelled && repelStrength > 0) {
      final dx = position.x - targetX;
      final dy = position.y - targetY;
      final distance = sqrt(dx * dx + dy * dy);
      
      if (distance > 0.1) {
        final repelForceX = (dx / distance) * repelStrength;
        final repelForceY = (dy / distance) * repelStrength;
        
        velocityX += repelForceX * dt;
        velocityY += repelForceY * dt;
      }
    }

    // Aplicar velocidad
    position.x += velocityX;
    position.y += velocityY;

    // Rebote en los bordes con damping
    final maxX = 1920.0; // Ancho aproximado de pantalla horizontal
    final maxY = 1080.0; // Alto aproximado de pantalla horizontal
    
    if (position.x < 0 || position.x > maxX) {
      velocityX = -velocityX * 0.8;
      position.x = position.x.clamp(0, maxX);
    }
    if (position.y < 0 || position.y > maxY) {
      velocityY = -velocityY * 0.8;
      position.y = position.y.clamp(0, maxY);
    }
  }

  /// Actualizar el punto de repulsión y la fuerza
  void repel(Vector2 centerPoint, double strength) {
    targetX = centerPoint.x;
    targetY = centerPoint.y;
    isBeingRepelled = true;
    repelStrength = strength;
  }

  /// Volver al caos normal
  void stopRepelling() {
    isBeingRepelled = false;
    repelStrength = 0.0;
  }
}
*/
