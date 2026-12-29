import 'package:app2_unit_converter/screens/cgpa_screen.dart';
import 'package:app2_unit_converter/screens/converter_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('converts 100 C to F', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ConverterScreen())),
    );
    await tester.enterText(find.byType(TextField), '100');
    await tester.tap(find.text('Convert'));
    await tester.pump();

    expect(find.text('212.00 °F'), findsOneWidget);
  });

  testWidgets('adds and removes a course', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: CgpaScreen())),
    );
    await tester.enterText(find.byType(TextFormField), '3');
    await tester.tap(find.text('Add course'));
    await tester.pump();

    expect(find.text('GPA: 5.00'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();

    expect(find.text('GPA: 0.00'), findsOneWidget);
  });
}
