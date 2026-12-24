import 'package:material_ui/material_ui.dart';
import 'package:pd2_companion_app/components/heist_list.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.title});
  final String title;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) =>
          constraints.maxWidth >= 800 ? DesktopLayout() : MobileLayout(),
    );
  }
}

class DesktopLayout extends StatefulWidget {
  const DesktopLayout({super.key});

  @override
  State<StatefulWidget> createState() => _DesktopLayoutState();
}

class _DesktopLayoutState extends State<DesktopLayout> {
  String? _selectedHeist;

  Widget heistToWidget(String? heist) => Text(heist ?? "");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SizedBox(
            width: 350,
            child: HeistList(
              onHeistSelected: (heist) =>
                  setState(() => _selectedHeist = heist),
            ),
          ),
          VerticalDivider(),
          Expanded(
            child: Center(child: heistToWidget(_selectedHeist)),
          ),
        ],
      ),
    );
  }
}

class MobileLayout extends StatefulWidget {
  const MobileLayout({super.key});

  @override
  State<StatefulWidget> createState() => _MobileLayoutState();
}

class _MobileLayoutState extends State<MobileLayout> {
  void goToHeist(String? heist) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => routeToScreen(heist)),
    );
  }

  Widget routeToScreen(String? route) {
    return PopScope(canPop: true, child: Text(route ?? ""));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Payday 2 Companion"),
      ),
      body: HeistList(onHeistSelected: (heist) => goToHeist(heist)),
    );
  }
}
