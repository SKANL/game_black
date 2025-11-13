import 'package:bloc_test/bloc_test.dart';
import 'package:dark_echo/title/cubit/cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TitleCubit', () {
    late TitleCubit titleCubit;

    setUp(() {
      titleCubit = TitleCubit();
    });

    tearDown(() {
      titleCubit.close();
    });

    test('initial state is TitleInitial', () {
      expect(titleCubit.state, isA<TitleInitial>());
    });

    blocTest<TitleCubit, TitleState>(
      'emits MenuFocused when focusMenu is called',
      build: () => titleCubit,
      act: (cubit) => cubit.focusMenu(),
      expect: () => [isA<MenuFocused>()],
    );

    blocTest<TitleCubit, TitleState>(
      'emits OptionArming when startArming is called',
      build: () => titleCubit,
      act: (cubit) => cubit.startArming(MenuOption.initiate),
      expect: () => [
        isA<OptionArming>()
            .having((state) => state.hoveredOption, 'hoveredOption',
                MenuOption.initiate)
            .having((state) => state.armProgress, 'armProgress', 0.0),
      ],
    );

    blocTest<TitleCubit, TitleState>(
      'emits OptionSelected when selectOption is called',
      build: () => titleCubit,
      act: (cubit) => cubit.selectOption(MenuOption.initiate),
      expect: () => [
        isA<OptionSelected>()
            .having((state) => state.option, 'option', MenuOption.initiate),
      ],
    );

    blocTest<TitleCubit, TitleState>(
      'emits CalibrationFailed when failCalibration is called',
      build: () => titleCubit,
      act: (cubit) => cubit.failCalibration(),
      // failCalibration emite CalibrationFailed inmediatamente,
      // luego TitleInitial después de 800ms (comportamiento asíncrono)
      skip: 0, // No skip, queremos todos los estados
      expect: () => [
        isA<CalibrationFailed>(),
        isA<TitleInitial>(), // Este llega después del delay
      ],
      wait: const Duration(milliseconds: 1000), // Esperar a que complete
    );

    blocTest<TitleCubit, TitleState>(
      'emits TitleInitial when resetToInitial is called',
      build: () => titleCubit,
      act: (cubit) => cubit.resetToInitial(),
      expect: () => [isA<TitleInitial>()],
    );

    blocTest<TitleCubit, TitleState>(
      'updates armProgress when updateArmProgress is called',
      build: () => titleCubit,
      seed: () => const OptionArming(hoveredOption: MenuOption.calibrate),
      act: (cubit) => cubit.updateArmProgress(0.5),
      expect: () => [
        isA<OptionArming>()
            .having((state) => state.armProgress, 'armProgress', 0.5),
      ],
    );
  });
}
