import 'package:dark_echo/title/cubit/title_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit que gestiona la lógica de la pantalla de título
/// Controla el flujo mental del Sujeto 7: del Caos al Enfoque al Armado
class TitleCubit extends Cubit<TitleState> {
  TitleCubit() : super(const TitleInitial());

  /// Enfocar la mente: transicionar del caos al menú visible
  void focusMenu() {
    emit(const MenuFocused());
  }

  /// Comenzar a armar una opción
  void startArming(MenuOption option) {
    emit(OptionArming(hoveredOption: option, armProgress: 0.0));
  }

  /// Actualizar el progreso de armado (usado para calibración)
  void updateArmProgress(double progress) {
    final currentState = state;
    if (currentState is OptionArming) {
      emit(currentState.copyWith(armProgress: progress));
    }
  }

  /// Seleccionar una opción armada
  void selectOption(MenuOption option) {
    emit(OptionSelected(option));
  }

  /// La calibración falló, volver al caos
  void failCalibration() {
    emit(const CalibrationFailed());
    
    // Volver al caos inicial después de un delay
    Future.delayed(const Duration(milliseconds: 800), () {
      if (!isClosed) {
        emit(const TitleInitial());
      }
    });
  }

  /// Volver al estado inicial (caos)
  void resetToInitial() {
    emit(const TitleInitial());
  }
}
