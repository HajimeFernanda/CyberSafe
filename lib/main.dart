import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CyberSafe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF091322),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.tealAccent,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const SecurityDashboard(),
    );
  }
}

class SecurityDashboard extends StatelessWidget {
  const SecurityDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF091322),
        title: const Row(
          children: [
            Icon(
              Icons.verified_user,
              color: Colors.tealAccent,
            ),
            SizedBox(width: 12),
            Text('CyberSafe'),
          ],
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Security Dashboard',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text('Protect your digital life.'),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF12283A),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.shield,
                      size: 65,
                      color: Colors.tealAccent,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Stay Cyber Safe',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text('Your digital security companion'),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2,
                children: const [
                  SecurityCard(
                    title: 'URL Checker',
                    icon: Icons.link,
                    color: Colors.tealAccent,
                  ),
                  SecurityCard(
                    title: 'Password Analyzer',
                    icon: Icons.lock,
                    color: Colors.lightBlueAccent,
                  ),
                  SecurityCard(
                    title: 'Phishing Awareness',
                    icon: Icons.warning_amber,
                    color: Colors.amber,
                  ),
                  SecurityCard(
                    title: 'Security Checklist',
                    icon: Icons.checklist,
                    color: Colors.greenAccent,
                  ),
                  SecurityCard(
                    title: 'Security Tips',
                    icon: Icons.lightbulb_outline,
                    color: Colors.purpleAccent,
                  ),
                  SecurityCard(
                    title: 'Privacy Guide',
                    icon: Icons.fingerprint,
                    color: Colors.lightBlueAccent,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Center(
                child: Text('CyberSafe v0.1.0'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SecurityCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const SecurityCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF142235),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$title - Coming soon'),
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 38, color: color),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                title,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}