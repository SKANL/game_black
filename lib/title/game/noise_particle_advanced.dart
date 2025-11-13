import 'dart:math';

import 'package:dark_echo/title/game/menu_game_advanced.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

/// Partícula avanzada con efectos dinámicos complejos
/// Representa el "ruido mental" del Sujeto 7 con comportamientos realistas
class NoiseParticleAdvanced extends CircleComponent 
    with HasGameReference<MenuGameAdvanced> {
  // Propiedades de movimiento
  late double velocityX;
  late double velocityY;
  double acceleration = 0.0;
  double friction = 0.95;
  
  // Atracción/Repulsión
  double attractionForce = 0.0;
  double repulsionForce = 0.0;
  Vector2 attractionPoint = Vector2.zero();
  Vector2 repulsionPoint = Vector2.zero();
  
  // Rotación y escala
  double rotation = 0.0;
  double rotationVelocity = 0.0;
  double targetScale = 1.0;
  double currentScale = 1.0;
  
  // Pulsación
  double pulsePhase = 0.0;
  double pulseAmplitude = 0.3;
  late double pulseFrequency;
  double brightness = 1.0;
  
  // Ruido Perlin
  late double noiseX;
  late double noiseY;
  double noiseSpeed = 0.02;
  
  // Tiempo de vida
  double age = 0.0;
  double? maxLifetime;
  
  // Estado
  bool isActive = true;

  NoiseParticleAdvanced({
    required Vector2 position,
    required double radius,
    Color? color,
    double? maxLifetime,
  }) : super(
    position: position,
    radius: radius,
    paint: Paint()
      ..color = color ?? const Color(0xFFFF4500)
      ..style = PaintingStyle.fill,
  ) {
    final random = Random();
    velocityX = (random.nextDouble() - 0.5) * 2.0;
    velocityY = (random.nextDouble() - 0.5) * 2.0;
    
    noiseX = random.nextDouble() * 1000;
    noiseY = random.nextDouble() * 1000;
    
    pulseFrequency = 2.0 + random.nextDouble() * 3.0;
    rotationVelocity = (random.nextDouble() - 0.5) * 0.1;
    
    this.maxLifetime = maxLifetime;
  }

  @override
  void update(double dt) {
    if (!isActive) return;
    
    age += dt;
    
    if (maxLifetime != null && age > maxLifetime!) {
      removeFromParent();
      return;
    }

    // Movimiento con fricción
    velocityX *= friction;
    velocityY *= friction;
    
    // Ruido Perlin
    noiseX += noiseSpeed * dt;
    noiseY += noiseSpeed * dt;
    velocityX += sin(noiseX) * 0.5;
    velocityY += cos(noiseY) * 0.5;
    
    // Atracción
    if (attractionForce > 0) {
      final dx = attractionPoint.x - position.x;
      final dy = attractionPoint.y - position.y;
      final distance = sqrt(dx * dx + dy * dy) + 0.1;
      
      final forceMagnitude = (attractionForce / (distance * distance + 100)) * 0.02;
      velocityX += (dx / distance) * forceMagnitude;
      velocityY += (dy / distance) * forceMagnitude;
    }
    
    // Repulsión
    if (repulsionForce > 0) {
      final dx = position.x - repulsionPoint.x;
      final dy = position.y - repulsionPoint.y;
      final distance = sqrt(dx * dx + dy * dy) + 0.1;
      
      final forceMagnitude = (repulsionForce / (distance * distance + 1.0)) * 0.03;
      velocityX += (dx / distance) * forceMagnitude;
      velocityY += (dy / distance) * forceMagnitude;
    }

    // Límites y rebote - usar tamaño del game dinámicamente
    final screenWidth = game.size.x;
    final screenHeight = game.size.y;
    
    if (position.x - radius < 0 || position.x + radius > screenWidth) {
      velocityX *= -0.7;
      position.x = position.x < screenWidth / 2 ? radius : screenWidth - radius;
    }
    if (position.y - radius < 0 || position.y + radius > screenHeight) {
      velocityY *= -0.7;
      position.y = position.y < screenHeight / 2 ? radius : screenHeight - radius;
    }

    // Limitar velocidad
    const maxVel = 4.0;
    final velMag = sqrt(velocityX * velocityX + velocityY * velocityY);
    if (velMag > maxVel) {
      velocityX = (velocityX / velMag) * maxVel;
      velocityY = (velocityY / velMag) * maxVel;
    }

    // Actualizar posición
    position.x += velocityX;
    position.y += velocityY;

    // Rotación
    rotation += rotationVelocity;
    rotationVelocity *= 0.98;

    // Pulsación
    pulsePhase += pulseFrequency * dt * 3.0;
    currentScale = targetScale * (1.0 + sin(pulsePhase) * pulseAmplitude);
    
    // Brillo
    if (maxLifetime != null) {
      brightness = 1.0 - (age / maxLifetime!);
    }

    super.update(dt);
  }

  @override
  void render(Canvas canvas) {
    canvas.save();
    canvas.translate(position.x, position.y);
    canvas.rotate(rotation);
    canvas.scale(currentScale, currentScale);

    final baseColor = paint.color;
    paint.color = Color.fromARGB(
      (baseColor.alpha * brightness).toInt(),
      baseColor.red,
      baseColor.green,
      baseColor.blue,
    );

    // Núcleo
    canvas.drawCircle(Offset.zero, radius, paint);
    
    // Glow
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 0.8;
    paint.color = paint.color.withAlpha((255 * brightness * 0.4).toInt());
    canvas.drawCircle(Offset.zero, radius + 1.5, paint);
    
    paint.style = PaintingStyle.fill;
    canvas.restore();
  }

  void attract(Vector2 point, double force) {
    attractionPoint = point;
    attractionForce = force;
  }

  void repel(Vector2 point, double force) {
    repulsionPoint = point;
    repulsionForce = force;
  }

  void swirl(Vector2 center, double force, double speed) {
    final dx = position.x - center.x;
    final dy = position.y - center.y;
    final angle = atan2(dy, dx);
    
    final tangentX = -sin(angle) * speed * force;
    final tangentY = cos(angle) * speed * force;
    
    velocityX += tangentX * 0.01;
    velocityY += tangentY * 0.01;
  }

  void shake(double intensity) {
    velocityX += (Random().nextDouble() - 0.5) * intensity;
    velocityY += (Random().nextDouble() - 0.5) * intensity;
  }

  void setTargetScale(double scale) {
    targetScale = scale;
  }

  void pulse(double amplitude) {
    pulseAmplitude = amplitude;
  }

  void resetChaos() {
    attractionForce = 0;
    repulsionForce = 0;
    targetScale = 1.0;
    pulseAmplitude = 0.3;
  }
}
