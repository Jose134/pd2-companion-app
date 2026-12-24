import 'package:material_ui/material_ui.dart';

class BigOil extends StatefulWidget {
  const BigOil({super.key});

  @override
  State<BigOil> createState() => _BigOilState();
}

class _BigOilState extends State<BigOil> {
  int selectedPressure = 0;
  int selectedH = 0;
  int selectedElement = 0;
  String remainingEnginesString = "";
  List<int> nitrogenEngines = [1, 4, 8, 11];
  List<int> deteriumEngines = [2, 5, 9, 12];
  List<int> heliumEngines = [3, 6, 7, 10];
  List<int> pressureHighEngines = [2, 3, 4, 6, 10, 11, 12];
  List<int> pressureLowEngines = [1, 3, 4, 5, 7, 8, 9, 10];
  List<int> hEngines = [1, 2];
  List<int> h2Engines = [3, 4, 5, 6];
  List<int> h3Engines = [7, 8, 9, 10, 11, 12];

  String getRemainingEngines(int element, int H, int pressure) {
    //
    List<int> engines = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
    List<int> filteredEngines = engines
        .where((engine) {
          if (element == 1) {
            return nitrogenEngines.contains(engine);
          }
          if (element == 2) {
            return deteriumEngines.contains(engine);
          }
          if (element == 3) {
            return heliumEngines.contains(engine);
          }
          return true;
        })
        .where((engine) {
          if (H == 1) {
            return hEngines.contains(engine);
          }
          if (H == 2) {
            return h2Engines.contains(engine);
          }
          if (H == 3) {
            return h3Engines.contains(engine);
          }
          return true;
        })
        .where((engine) {
          if (pressure == 1) {
            return pressureHighEngines.contains(engine);
          }
          if (pressure == 2) {
            return pressureLowEngines.contains(engine);
          }
          return true;
        })
        .toList();

    return filteredEngines.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Image(image: AssetImage('assets/images/firstFloorBigOilDay2.png')),
          const Image(image: AssetImage('assets/images/groundFloorBigOilDay2.png')),
          SegmentedButton(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: 0, label: Text("???")),
              ButtonSegment(value: 1, label: Text("NITROGEN")),
              ButtonSegment(value: 2, label: Text("DETERIUM")),
              ButtonSegment(value: 3, label: Text("HELIUM")),
            ],
            selected: <int>{selectedElement},
            onSelectionChanged: (newSelection) {
              setState(() {
                selectedElement = newSelection.first;
              });
            },
          ),
          SegmentedButton(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: 0, label: Text("???")),
              ButtonSegment(value: 1, label: Text("H")),
              ButtonSegment(value: 2, label: Text("H2")),
              ButtonSegment(value: 3, label: Text("H3")),
            ],
            selected: <int>{selectedH},
            onSelectionChanged: (newSelection) {
              setState(() {
                selectedH = newSelection.first;
              });
            },
          ),
          SegmentedButton(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: 0, label: Text("???")),
              ButtonSegment(value: 1, label: Text("≥5783")),
              ButtonSegment(value: 2, label: Text("≤5812")),
            ],
            selected: <int>{selectedPressure},
            onSelectionChanged: (newSelection) {
              setState(() {
                selectedPressure = newSelection.first;
              });
            },
          ),
          Text(
            getRemainingEngines(selectedElement, selectedH, selectedPressure),
          ),
          ElevatedButton(
            onPressed: () => setState(() {
              selectedElement = 0;
              selectedH = 0;
              selectedPressure = 0;
            }),
            child: Text("RESET"),
          ),
        ],
      ),
    );
  }
}
