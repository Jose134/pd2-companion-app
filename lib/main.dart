import 'package:material_ui/material_ui.dart';
import 'package:pd2_companion_app/components/app_shell.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  static const seedColor = Color.fromARGB(255, 30, 0, 255); //

  static final darkTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
    ), //
  );

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: seedColor)),
      darkTheme: darkTheme,
      themeMode: ThemeMode.dark,
      home: const AppShell(title: 'PD2'),
    );
  }
}