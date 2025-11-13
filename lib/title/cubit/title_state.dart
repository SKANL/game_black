import 'package:equatable/equatable.dart';

/// Opciones del menú mental
enum MenuOption {
  initiate, // INICIAR PROTOCOLO (Story Mode)
  synchronize, // SINCRONIZAR ECO (Multiplayer)
  calibrate, // CALIBRAR NEURAL (Settings)
  disconnect, // DESCONECTAR (Quit)
}

/// Estado base del menú
abstract class TitleState extends Equatable {
  const TitleState();

  @override
  List<Object?> get props => [];
}

/// Estado inicial: caos, ruido, sin interfaz visible
class TitleInitial extends TitleState {
  const TitleInitial();
}

/// Estado de enfoque: el jugador mantiene presionado, el menú aparece
class MenuFocused extends TitleState {
  const MenuFocused();
}

/// Una opción está siendo armada (el dedo está sobre ella)
class OptionArming extends TitleState {
  final MenuOption? hoveredOption;
  final double armProgress; // 0.0 a 1.0

  const OptionArming({
    this.hoveredOption,
    this.armProgress = 0.0,
  });

  OptionArming copyWith({
    MenuOption? hoveredOption,
    double? armProgress,
  }) {
    return OptionArming(
      hoveredOption: hoveredOption ?? this.hoveredOption,
      armProgress: armProgress ?? this.armProgress,
    );
  }

  @override
  List<Object?> get props => [hoveredOption, armProgress];
}

/// Una opción fue completada y confirmada
class OptionSelected extends TitleState {
  final MenuOption option;

  const OptionSelected(this.option);

  @override
  List<Object?> get props => [option];
}

/// La calibración falló: el caos ganó
class CalibrationFailed extends TitleState {
  const CalibrationFailed();
}
