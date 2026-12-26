import 'package:material_ui/material_ui.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final controller = TextEditingController();
  final units = {
    'Temperature': ['°C', '°F'],
    'Length': ['m', 'ft', 'cm'],
    'Weight': ['kg', 'lb'],
  };
  // Size of each unit in metres or kilograms
  final sizes = {'m': 1.0, 'ft': 0.3048, 'cm': 0.01, 'kg': 1.0, 'lb': 0.453592};

  String category = 'Temperature';
  String from = '°C';
  String to = '°F';
  String answer = '';

  void convert() {
    final value = double.tryParse(controller.text);
    setState(() {
      if (value == null || !value.isFinite) {
        answer = 'Please enter a number';
      } else if (category != 'Temperature' && value < 0) {
        answer = 'Length and weight cannot be negative';
      } else {
        double result = value;
        if (category != 'Temperature') {
          result = value * sizes[from]! / sizes[to]!;
        } else if (from == '°C' && to == '°F') {
          result = value * 9 / 5 + 32;
        } else if (from == '°F' && to == '°C') {
          result = (value - 32) * 5 / 9;
        }
        answer = '${result.toStringAsFixed(2)} $to';
      }
    });
  }

  Widget menu(String selected, Iterable<String> items, void Function(String) pick) {
    return DropdownButton<String>(
      value: selected,
      items: items
          .map((i) => DropdownMenuItem(value: i, child: Text(i)))
          .toList(),
      onChanged: (value) => setState(() {
        pick(value!);
        answer = '';
      }),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          menu(category, units.keys, (value) {
            category = value;
            from = units[value]![0];
            to = units[value]![1];
          }),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              menu(from, units[category]!, (value) => from = value),
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text('to'),
              ),
              menu(to, units[category]!, (value) => to = value),
            ],
          ),
          TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
              signed: true,
            ),
            decoration: const InputDecoration(labelText: 'Enter value'),
          ),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: convert, child: const Text('Convert')),
          const SizedBox(height: 12),
          Text(answer, style: const TextStyle(fontSize: 22)),
        ],
      ),
    );
  }
}
