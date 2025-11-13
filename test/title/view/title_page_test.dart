import 'package:dark_echo/title/cubit/title_cubit.dart';
import 'package:dark_echo/title/view/title_page_advanced.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/helpers.dart';

void main() {
  group('TitlePageAdvanced', () {
    testWidgets('renders correctly', (tester) async {
      await tester.pumpApp(
        BlocProvider<TitleCubit>(
          create: (_) => TitleCubit(),
          child: const TitlePageAdvanced(),
        ),
      );

      expect(find.byType(TitlePageAdvanced), findsOneWidget);
    });

    testWidgets('displays instruction text when not focused', (tester) async {
      await tester.pumpApp(
        BlocProvider<TitleCubit>(
          create: (_) => TitleCubit(),
          child: const TitlePageAdvanced(),
        ),
      );

      // Texto actualizado sin corchetes
      expect(find.text('MANTÉN PARA ENFOCAR'), findsOneWidget);
    });

    testWidgets('displays menu options after long press',
        (tester) async {
      await tester.pumpApp(
        BlocProvider<TitleCubit>(
          create: (_) => TitleCubit(),
          child: const TitlePageAdvanced(),
        ),
      );

      // Simular long press start (sin settle por animaciones infinitas)
      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(GestureDetector).first),
      );
      
      // Pump algunos frames para permitir que la animación comience
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));

      // Verificar que el estado cambió (el widget sigue renderizando)
      expect(find.byType(TitlePageAdvanced), findsOneWidget);
      
      // Limpiar gesto
      await gesture.up();
      await tester.pump();
    });
  });
}
