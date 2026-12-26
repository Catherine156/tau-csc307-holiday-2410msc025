import 'package:material_ui/material_ui.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final controller = TextEditingController();
  String answer = '';

  void convert() {
    final value = double.tryParse(controller.text);
    setState(() {
      if (value == null) {
        answer = 'Please enter a number';
      } else {
        final result = value * 9 / 5 + 32;
        answer = '$result °F';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: controller,
            decoration: const InputDecoration(labelText: 'Temperature in °C'),
          ),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: convert, child: const Text('Convert')),
          const SizedBox(height: 12),
          Text(answer),
        ],
      ),
    );
  }
}