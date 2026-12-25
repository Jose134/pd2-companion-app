import 'package:material_ui/material_ui.dart';

class BigOil extends StatefulWidget {
  const BigOil({super.key});

  @override
  State<BigOil> createState() => _BigOilState();
}

enum ElementOption { unknown, nitrogen, deterium, helium }

enum HydrogenOption { unknown, oneHydrogen, twoHydrogen, threeHydrogen }

enum PressureOption { unknown, higherOrEqual5783, lowerOrEqual5812 }

class _BigOilState extends State<BigOil> {
  ElementOption selectedElement = ElementOption.unknown;
  HydrogenOption selectedHydrogen = HydrogenOption.unknown;
  PressureOption selectedPressure = PressureOption.unknown;
  String remainingEnginesString = "";

  static final List<int> allEngines = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
  static final Map<ElementOption, List<int>> elementToEngines = {
    ElementOption.unknown: allEngines,
    ElementOption.nitrogen: [1, 4, 8, 11],
    ElementOption.deterium: [2, 5, 9, 12],
    ElementOption.helium: [3, 6, 7, 10],
  };

  static final Map<HydrogenOption, List<int>> hydrogenToEngines = {
    HydrogenOption.unknown: allEngines,
    HydrogenOption.oneHydrogen: [1, 2],
    HydrogenOption.twoHydrogen: [3, 4, 5, 6],
    HydrogenOption.threeHydrogen: [7, 8, 9, 10, 11, 12],
  };

  static final Map<PressureOption, List<int>> pressureToEngines = {
    PressureOption.unknown: allEngines,
    PressureOption.higherOrEqual5783: [2, 3, 4, 6, 10, 11, 12],
    PressureOption.lowerOrEqual5812: [1, 3, 4, 5, 7, 8, 9, 10],
  };

  Set<int> get remainingEngines {
    return allEngines
        .where(
          (engine) =>
              elementToEngines[selectedElement]!.contains(engine) &&
              hydrogenToEngines[selectedHydrogen]!.contains(engine) &&
              pressureToEngines[selectedPressure]!.contains(engine),
        )
        .toSet();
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
              ButtonSegment(value: ElementOption.unknown, label: Text("???")),
              ButtonSegment(
                value: ElementOption.nitrogen,
                label: Text("NITROGEN"),
              ),
              ButtonSegment(
                value: ElementOption.deterium,
                label: Text("DETERIUM"),
              ),
              ButtonSegment(value: ElementOption.helium, label: Text("HELIUM")),
            ],
            selected: <ElementOption>{selectedElement},
            onSelectionChanged: (newSelection) {
              setState(() {
                selectedElement = newSelection.first;
              });
            },
          ),
          SegmentedButton(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: HydrogenOption.unknown, label: Text("???")),
              ButtonSegment(
                value: HydrogenOption.oneHydrogen,
                label: Text("H"),
              ),
              ButtonSegment(
                value: HydrogenOption.twoHydrogen,
                label: Text("2 x H"),
              ),
              ButtonSegment(
                value: HydrogenOption.threeHydrogen,
                label: Text("3 x H"),
              ),
            ],
            selected: <HydrogenOption>{selectedHydrogen},
            onSelectionChanged: (newSelection) {
              setState(() {
                selectedHydrogen = newSelection.first;
              });
            },
          ),
          SegmentedButton(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: PressureOption.unknown, label: Text("???")),
              ButtonSegment(
                value: PressureOption.higherOrEqual5783,
                label: Text("≥5783"),
              ),
              ButtonSegment(
                value: PressureOption.lowerOrEqual5812,
                label: Text("≤5812"),
              ),
            ],
            selected: <PressureOption>{selectedPressure},
            onSelectionChanged: (newSelection) {
              setState(() {
                selectedPressure = newSelection.first;
              });
            },
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("DOORS"),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      _DoorCell(label: "12", highlighted: remainingEngines.contains(12)),
                      _DoorCell(label: "10", highlighted: remainingEngines.contains(10)),
                      _DoorCell(label: "8", highlighted: remainingEngines.contains(8)),
                    ],
                  ),
                  Column(
                    children: [
                      _DoorCell(label: "7", highlighted: remainingEngines.contains(7)),
                      _DoorCell(label: "9", highlighted: remainingEngines.contains(9)),
                      _DoorCell(label: "11", highlighted: remainingEngines.contains(11)),
                    ],
                  ),
                  _DoorCell(label: "STAIRS", width: 72, height: 120),
                  Column(
                    children: [
                      _DoorCell(label: "2", highlighted: remainingEngines.contains(2)),
                      _DoorCell(label: "4", highlighted: remainingEngines.contains(4)),
                      _DoorCell(label: "6", highlighted: remainingEngines.contains(6)),
                    ],
                  ),
                  Column(
                    children: [
                      _DoorCell(label: "1", highlighted: remainingEngines.contains(1)),
                      _DoorCell(label: "3", highlighted: remainingEngines.contains(3)),
                      _DoorCell(label: "5", highlighted: remainingEngines.contains(5)),
                    ],
                  ),
                ],
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () => setState(() {
              selectedElement = ElementOption.unknown;
              selectedHydrogen = HydrogenOption.unknown;
              selectedPressure = PressureOption.unknown;
            }),
            child: Text("RESET"),
          ),
        ],
      ),

    );
  }
}

class _DoorCell extends StatelessWidget {
  const _DoorCell({super.key, required this.label, this.width = 48, this.height = 40, this.highlighted = false});
  final String label;
  final double width;
  final double height;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: Text(label, textAlign: TextAlign.center, style: highlighted ? TextStyle(color: Colors.lightGreen) : TextStyle()),
    );
  }
}
