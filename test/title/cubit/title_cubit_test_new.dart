import 'package:bloc_test/bloc_test.dart';
import 'package:dark_echo/title/cubit/title_cubit.dart';
import 'package:dark_echo/title/cubit/title_state.dart';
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
        isA<OptionArming>().having(
          (state) => state.hoveredOption,
          'hoveredOption',
          MenuOption.initiate,
        )
      ],
    );

    blocTest<TitleCubit, TitleState>(
      'emits OptionSelected when selectOption is called',
      build: () => titleCubit,
      act: (cubit) => cubit.selectOption(MenuOption.initiate),
      expect: () => [isA<OptionSelected>()],
    );

    blocTest<TitleCubit, TitleState>(
      'emits CalibrationFailed when failCalibration is called',
      build: () => titleCubit,
      act: (cubit) => cubit.failCalibration(),
      expect: () => [isA<CalibrationFailed>()],
    );

    blocTest<TitleCubit, TitleState>(
      'emits TitleInitial when resetToInitial is called',
      build: () => titleCubit,
      act: (cubit) => cubit.resetToInitial(),
      expect: () => [isA<TitleInitial>()],
    );

    blocTest<TitleCubit, TitleState>(
      'updates arm progress when updateArmProgress is called',
      build: () => titleCubit,
      seed: () => const OptionArming(hoveredOption: MenuOption.calibrate),
      act: (cubit) => cubit.updateArmProgress(0.5),
      expect: () => [
        isA<OptionArming>().having((state) => state.armProgress, 'armProgress', 0.5)
      ],
    );
  });
}
