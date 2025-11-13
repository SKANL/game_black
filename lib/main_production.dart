import 'package:dark_echo/app/app.dart';
import 'package:dark_echo/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
