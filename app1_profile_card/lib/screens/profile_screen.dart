import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  Widget infoCard(IconData icon, String label, String value) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(value),
        subtitle: Text(label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          Icon(isDark ? Icons.dark_mode : Icons.light_mode),
          Switch(value: isDark, onChanged: onThemeChanged),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: const LinearGradient(
                      colors: [Colors.deepPurple, Colors.indigo],
                    ),
                  ),
                  child: const Column(
                    children: [
                      CircleAvatar(
                        radius: 64,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 60,
                          backgroundImage: AssetImage('assets/me.jpeg'),
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Falode Catherine',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Computer Science Student',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Hi, I am Catherine, a computer science student at Thomas Adewumi University.',
                    textAlign: TextAlign.center,
                  ),
                ),
                infoCard(Icons.badge, 'Matric number', '24/10Msc025'),
                infoCard(Icons.school, 'Department',
                    'Mathematics & Computing Sciences'),
                infoCard(Icons.stairs, 'Level', '300'),
                infoCard(Icons.email, 'Email', 'falode.catherine@st.tau.edu.ng'),
                infoCard(Icons.phone, 'Phone', '08034983898'),
                infoCard(Icons.code, 'GitHub', 'Catherine156'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}