import 'package:material_ui/material_ui.dart';
import 'screens/converter_screen.dart';
import 'screens/cgpa_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: TabBarHeader(),
          body: TabBarView(
            children: [
              ConverterScreen(),
              CgpaScreen(),
            ],
          ),
        ),
      ),
    );
  }
}

class TabBarHeader extends StatelessWidget implements PreferredSizeWidget {
  const TabBarHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(104);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Student Calculator'),
      bottom: const TabBar(
        tabs: [
          Tab(text: 'Converter'),
          Tab(text: 'CGPA'),
        ],
      ),
    );
  }
}