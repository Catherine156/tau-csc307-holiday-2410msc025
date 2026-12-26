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
  final points = {'A': 5, 'B': 4, 'C': 3, 'D': 2, 'E': 1, 'F': 0};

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

  double get gpa {
    int totalUnits = 0;
    int totalPoints = 0;
    for (final item in courses) {
      final int unit = item['unit'];
      totalUnits += unit;
      totalPoints += unit * points[item['grade']]!;
    }
    return totalUnits == 0 ? 0 : totalPoints / totalUnits;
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
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Course unit'),
          ),
          DropdownButton<String>(
            value: grade,
            items: points.keys
                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                .toList(),
            onChanged: (value) => setState(() => grade = value!),
          ),
          ElevatedButton(onPressed: addCourse, child: const Text('Add course')),
          Text(message),
          Text(
            'GPA: ${gpa.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 22),
          ),

          if (courses.isEmpty) const Text('No courses added yet'),
          for (final item in courses)
            Card(
              child: ListTile(
                title: Text(item['course']),
                subtitle: Text('Grade ${item['grade']}, ${item['unit']} units'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => setState(() => courses.remove(item)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

