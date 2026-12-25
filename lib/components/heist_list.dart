import 'package:material_ui/material_ui.dart';
import 'package:pd2_companion_app/routing/routes.dart';

class HeistList extends StatefulWidget {
  const HeistList({super.key, required this.onHeistSelected});
  final Function(String? heist) onHeistSelected;

  @override
  State<HeistList> createState() => _HeistListState();
}

class _HeistListState extends State<HeistList> {
  List<String> filteredHeists = Routes.routes;

  void updateFilter(String filter) {
    setState(() {
      filteredHeists = Routes.routes
          .where((route) => route.toLowerCase().contains(filter.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(onChanged: updateFilter),
        Expanded(
          child: ListView.builder(
            itemCount: filteredHeists.length,
            itemBuilder: (context, index) {
              return ListTile(
                onTap: () => widget.onHeistSelected(filteredHeists[index]),
                title: Text(filteredHeists[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
