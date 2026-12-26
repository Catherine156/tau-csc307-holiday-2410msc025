import 'package:material_ui/material_ui.dart';

class CgpaScreen extends StatefulWidget {
  const CgpaScreen({super.key});

  @override
  State<CgpaScreen> createState() => _CgpaScreenState();
}

class _CgpaScreenState extends State<CgpaScreen> {
  final unitController = TextEditingController();
  String course = 'CSC';
  String grade = 'A';
  String message = '';
  final List<Map<String, dynamic>> courses = [];

  void addCourse() {
    final unit = int.tryParse(unitController.text);
    setState(() {
      if (unit == null || unit <= 0) {
        message = 'Enter a unit above 0';
      } else {
        courses.add({'course': course, 'unit': unit, 'grade': grade});
        unitController.clear();
        message = '';
      }
    });
  }

  @override
  void dispose() {
    unitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          DropdownButton<String>(
            value: course,
            items: ['CSC', 'MTH', 'COS', 'IFT', 'ICT']
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (value) => setState(() => course = value!),
          ),
          TextField(
            controller: unitController,
            decoration: const InputDecoration(labelText: 'Course unit'),
          ),
          DropdownButton<String>(
            value: grade,
            items: ['A', 'B', 'C', 'D', 'E', 'F']
                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                .toList(),
            onChanged: (value) => setState(() => grade = value!),
          ),
          ElevatedButton(onPressed: addCourse, child: const Text('Add course')),
          Text(message),
          for (final item in courses)
            Card(
              child: ListTile(
                title: Text(item['course']),
                subtitle: Text('Grade ${item['grade']}, ${item['unit']} units'),
              ),
            ),
        ],
      ),
    );
  }
}
