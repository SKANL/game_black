import 'dart:math';

import 'package:dark_echo/title/game/game.dart';
import 'package:flame/game.dart';

enum MenuState { chaos, focus, selecting }

/// GameWidget avanzado con efectos dinámicos y comportamientos realistas
class MenuGameAdvanced extends FlameGame {
  late List<NoiseParticleAdvanced> particles;
  MenuState menuState = MenuState.chaos;
  
  // Parámetros de interacción
  Vector2 focusPoint = Vector2.zero();
  double repelStrength = 0.0;
  double targetRepelStrength = 0.0;
  
  // Vórtices y campos de fuerza
  List<VortexField> vortices = [];
  
  // Callbacks para comunicación con Flutter
  void Function(MenuState)? onStateChange;

  MenuGameAdvanced() : super();

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    
    // CRÍTICO: No crear partículas aquí porque size aún no está inicializado
    // Las partículas se crearán en onMount() cuando el tamaño sea conocido
    particles = [];
  }

  @override
  void onMount() {
    super.onMount();
    
    // AHORA sí crear partículas con el tamaño real del canvas
    if (particles.isEmpty) {
      _initializeParticles();
    }
  }

  /// Inicializar partículas con distribución aleatoria uniforme
  void _initializeParticles() {
    const particleCount = 500;
    final random = Random();
    
    // Usar el tamaño real del game
    final width = size.x;
    final height = size.y;
    
    for (int i = 0; i < particleCount; i++) {
      final particle = NoiseParticleAdvanced(
        position: Vector2(
          random.nextDouble() * width,
          random.nextDouble() * height,
        ),
        radius: random.nextDouble() * 3 + 2,
      );
      add(particle);
      particles.add(particle);
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    // Interpolar repelStrength hacia target
    repelStrength += (targetRepelStrength - repelStrength) * 0.08;
    
    // Actualizar vórtices
    for (final vortex in vortices) {
      vortex.update(dt);
    }
    
    // Limpiar vórtices muertos (FIX: remover vórtices vencidos)
    vortices.removeWhere((vortex) => !vortex.isAlive);
    
    // Aplicar fuerzas globales
    switch (menuState) {
      case MenuState.chaos:
        _updateChaosState(dt);
      case MenuState.focus:
        _updateFocusState(dt);
      case MenuState.selecting:
        _updateSelectingState(dt);
    }
  }

  void _updateChaosState(double dt) {
    // Las partículas están en su estado natural caótico
    targetRepelStrength = 0.0;
    for (final particle in particles) {
      particle.resetChaos();
    }
  }

  void _updateFocusState(double dt) {
    // Repeler partículas del punto de enfoque
    targetRepelStrength = 15.0;
    for (final particle in particles) {
      particle.repel(focusPoint, repelStrength);
    }
  }

  void _updateSelectingState(double dt) {
    // Crear vórtices y efectos más complejos
    targetRepelStrength = 20.0;
    for (final particle in particles) {
      particle.repel(focusPoint, repelStrength);
      
      // Aplicar vórtices
      for (final vortex in vortices) {
        particle.swirl(vortex.position, vortex.force, vortex.speed);
      }
    }
  }

  /// Cambiar estado del menú
  void setMenuState(MenuState state) {
    if (menuState != state) {
      menuState = state;
      onStateChange?.call(state);
      
      // Efectos especiales por cambio de estado
      switch (state) {
        case MenuState.focus:
          _createFocusWave();
        case MenuState.chaos:
          _createChaosExplosion();
        default:
          break;
      }
    }
  }

  /// Actualizar punto de enfoque en tiempo real
  void updateFocusPoint(Vector2 point) {
    focusPoint = point;
  }

  /// Crear onda de enfoque
  void _createFocusWave() {
    // Crear pequeños vórtices alrededor del punto
    vortices.clear();
    final random = Random();
    for (int i = 0; i < 3; i++) {
      vortices.add(VortexField(
        position: focusPoint + Vector2(
          random.nextDouble() * 200 - 100,
          random.nextDouble() * 200 - 100,
        ),
        force: 5.0,
        speed: 2.0 + random.nextDouble(),
      ));
    }
  }

  /// Crear explosión caótica
  void _createChaosExplosion() {
    vortices.clear();
    for (final particle in particles) {
      particle.shake(2.0);
    }
  }

  /// Crear efecto de glitch (para CALIBRAR)
  void createGlitchEffect(Vector2 center) {
    for (final particle in particles) {
      final distance = particle.position.distanceTo(center);
      if (distance < 400) {
        particle.shake(0.5 + Random().nextDouble());
      }
    }
  }

  /// Crear efecto de pulso (para opciones)
  void createPulseEffect(Vector2 center, double intensity) {
    for (final particle in particles) {
      final distance = particle.position.distanceTo(center);
      if (distance < 500) {
        particle.pulse(intensity);
      }
    }
  }

  /// Crear efecto de colapso (para DESCONECTAR)
  void createCollapseEffect(Vector2 center) {
    for (final particle in particles) {
      particle.attract(center, 30.0);
      particle.pulse(0.8);
    }
  }
}

/// Representa un campo de vórtice/remolino
class VortexField {
  Vector2 position;
  double force;
  double speed;
  double age = 0.0;
  double lifetime = 2.0; // segundos

  VortexField({
    required this.position,
    required this.force,
    required this.speed,
  });

  void update(double dt) {
    age += dt;
    // El vórtice se debilita con el tiempo
    if (age > lifetime) {
      force = 0.0;
    } else {
      force *= 0.98; // Debilitarse gradualmente
    }
  }

  bool get isAlive => age < lifetime && force > 0.01;
}
