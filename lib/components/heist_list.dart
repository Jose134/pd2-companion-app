import 'package:material_ui/material_ui.dart';
import 'package:pd2_companion_app/routing/routes.dart';

class HeistList extends StatelessWidget {
  const HeistList({super.key, required this.onHeistSelected});
  final Function(String? heist) onHeistSelected;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: Routes.routes.length,
      itemBuilder: (context, index) {
        return ListTile(
          onTap: () => onHeistSelected(Routes.routes[index]),
          title: Text(Routes.routes[index]),
        );
      },
    );
  }
}