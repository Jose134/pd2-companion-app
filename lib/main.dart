import 'package:material_ui/material_ui.dart';
import 'package:pd2_companion_app/routing/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'PD2'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String? _routeSelected;

  ListView buildNavigation() {
    return ListView.builder(
      itemCount: Routes.routes.length,
      itemBuilder: (context, index) {
        return ListTile(
          onTap: () => setState(() => _routeSelected = Routes.routes[index]),
          title: Text(Routes.routes[index]),
        );
      },
    );
  }

  Widget routeToScreen(String? route) {
    return Text(route ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: _routeSelected == null
        ? buildNavigation()
        : routeToScreen(_routeSelected),
    );
  }
}