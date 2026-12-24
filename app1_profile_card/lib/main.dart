import 'package:material_ui/material_ui.dart';


void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Profile'),
          actions: [
            Switch(
              value: isDark,
              onChanged: (value) {
                setState(() {
                  isDark = value;
                });
              },
            ),
          ],
        ),
        body: const Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                CircleAvatar(radius: 50, backgroundImage: AssetImage('assets/me.jpeg')),
                SizedBox(height: 12),
                Text(
                  'Name: Falode Catherine',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text('Matric No: 24/10Msc025'),
                Text('Department: Mathematics & Computing Sciences'),
                Text('Level: 300'),
              Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Hi, I am Catherine, a computer science student at Thomas Adewumi University.',
                  textAlign: TextAlign.center,
                ),
              ),
                Card(
                  child: ListTile(
                    leading: Icon(Icons.email),
                    title: Text('falode.catherine@st.tau.edu.ng'),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: Icon(Icons.phone),
                    title: Text('08034983898'),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: Icon(Icons.code),
                    title: Text('GitHub: Catherine156 '),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}