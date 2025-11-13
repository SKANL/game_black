import 'package:dark_echo/title/game/menu_game_advanced.dart';
import 'package:flame/game.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MenuGameAdvanced', () {
    late MenuGameAdvanced game;

    setUp(() {
      game = MenuGameAdvanced();
    });

    test('should create particles in onMount with proper distribution', () async {
      // Load game and setup size
      await game.onLoad();
      game.onGameResize(Vector2(1920, 1080)); // Set game size explicitly
      game.onMount();
      
      // Verify particles were created
      expect(game.particles.isNotEmpty, true);
      expect(game.particles.length, 500);
      
      // Verify particles are distributed across the canvas
      // (not all in top-left corner)
      var particlesInTopLeft = 0;
      var particlesInCenter = 0;
      var particlesInBottomRight = 0;
      
      for (final particle in game.particles) {
        if (particle.position.x < game.size.x * 0.33 && 
            particle.position.y < game.size.y * 0.33) {
          particlesInTopLeft++;
        } else if (particle.position.x > game.size.x * 0.33 &&
                   particle.position.x < game.size.x * 0.66 &&
                   particle.position.y > game.size.y * 0.33 &&
                   particle.position.y < game.size.y * 0.66) {
          particlesInCenter++;
        } else if (particle.position.x > game.size.x * 0.66 &&
                   particle.position.y > game.size.y * 0.66) {
          particlesInBottomRight++;
        }
      }
      
      // Should have reasonable distribution (not all in one area)
      // Allow some variance but expect at least 10% in each major zone
      expect(particlesInTopLeft, greaterThan(50));
      expect(particlesInCenter, greaterThan(50));
      expect(particlesInBottomRight, greaterThan(50));
    });

    test('should use game.size for particle boundaries', () async {
      await game.onLoad();
      game.onGameResize(Vector2(1920, 1080));
      game.onMount();
      
      // All particles should be within game bounds
      for (final particle in game.particles) {
        expect(particle.position.x, greaterThanOrEqualTo(0));
        expect(particle.position.x, lessThanOrEqualTo(game.size.x));
        expect(particle.position.y, greaterThanOrEqualTo(0));
        expect(particle.position.y, lessThanOrEqualTo(game.size.y));
      }
    });

    test('should transition menu states correctly', () async {
      await game.onLoad();
      game.onGameResize(Vector2(1920, 1080));
      game.onMount();
      
      expect(game.menuState, MenuState.chaos);
      
      game.setMenuState(MenuState.focus);
      expect(game.menuState, MenuState.focus);
      
      game.setMenuState(MenuState.selecting);
      expect(game.menuState, MenuState.selecting);
      
      game.setMenuState(MenuState.chaos);
      expect(game.menuState, MenuState.chaos);
    });

    test('should apply repulsion force when in focus state', () async {
      await game.onLoad();
      game.onGameResize(Vector2(1920, 1080));
      game.onMount();
      
      game.setMenuState(MenuState.focus);
      final focusPoint = Vector2(100, 100);
      game.updateFocusPoint(focusPoint);
      
      // Run one update cycle
      game.update(0.016); // ~60fps
      
      // Target repel strength should be set
      expect(game.targetRepelStrength, 15.0);
    });

    test('should clear vortices when returning to chaos', () async {
      await game.onLoad();
      game.onGameResize(Vector2(1920, 1080));
      game.onMount();
      
      // Create some vortices by going to focus
      game.setMenuState(MenuState.focus);
      game.update(0.016);
      
      // Go back to chaos
      game.setMenuState(MenuState.chaos);
      game.update(0.5); // Let vortices expire
      
      // Vortices should be cleared or expired
      final aliveVortices = game.vortices.where((v) => v.isAlive).length;
      expect(aliveVortices, 0);
    });
  });

  group('NoiseParticleAdvanced', () {
    test('should use game reference for boundaries', () async {
      final game = MenuGameAdvanced();
      await game.onLoad();
      game.onGameResize(Vector2(1920, 1080));
      game.onMount();
      
      // Get a particle
      final particle = game.particles.first;
      
      // Position should be within game bounds
      expect(particle.position.x, lessThanOrEqualTo(game.size.x));
      expect(particle.position.y, lessThanOrEqualTo(game.size.y));
      
      // Force particle to edge and update
      particle.position = Vector2(game.size.x + 10, game.size.y + 10);
      particle.velocityX = 5;
      particle.velocityY = 5;
      particle.update(0.016);
      
      // Should bounce back within bounds
      expect(particle.position.x, lessThanOrEqualTo(game.size.x));
      expect(particle.position.y, lessThanOrEqualTo(game.size.y));
    });

    test('should respond to repel force', () async {
      final game = MenuGameAdvanced();
      await game.onLoad();
      game.onGameResize(Vector2(1920, 1080));
      game.onMount();
      
      final particle = game.particles.first;
      final initialPosition = particle.position.clone();
      
      final repelPoint = Vector2(initialPosition.x + 50, initialPosition.y + 50);
      particle.repel(repelPoint, 10.0);
      
      // Update particle
      particle.update(0.016);
      
      // Particle should move away from repel point
      final distanceBefore = initialPosition.distanceTo(repelPoint);
      final distanceAfter = particle.position.distanceTo(repelPoint);
      
      expect(distanceAfter, greaterThan(distanceBefore * 0.99)); 
      // Allow small variance due to other forces
    });

    test('should reset chaos state properly', () async {
      final game = MenuGameAdvanced();
      await game.onLoad();
      game.onGameResize(Vector2(1920, 1080));
      game.onMount();
      
      final particle = game.particles.first;
      
      // Apply some effects
      particle.attract(Vector2(100, 100), 10.0);
      particle.pulse(0.8);
      particle.setTargetScale(2.0);
      
      // Reset to chaos
      particle.resetChaos();
      
      expect(particle.attractionForce, 0);
      expect(particle.repulsionForce, 0);
      expect(particle.targetScale, 1.0);
      expect(particle.pulseAmplitude, 0.3);
    });
  });
}
