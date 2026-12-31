import 'package:flutter/material.dart';

void main() => runApp(const ZenovaApp());

class ZenovaApp extends StatelessWidget {
  const ZenovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZENOVA AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B0B18),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B5CF6),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const ZenovaHome(),
    );
  }
}

class ZenovaHome extends StatefulWidget {
  const ZenovaHome({super.key});

  @override
  State<ZenovaHome> createState() => _ZenovaHomeState();
}

class _ZenovaHomeState extends State<ZenovaHome> {
  int selectedTab = 0;

  final sections = const [
    _Feature('AI Chat', 'Ask questions and get helpful answers.', Icons.smart_toy),
    _Feature('AI Creator', 'Create stories and video prompts.', Icons.auto_awesome),
    _Feature('Fun Zone', 'Quizzes and mini-game ideas.', Icons.sports_esports),
    _Feature('Idea Lab', 'Turn a thought into a project plan.', Icons.lightbulb),
    _Feature('Viral Zone', 'Explore and share creative ideas.', Icons.public),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ZENOVA AI', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
            Text('Your World. Your Ideas. Your AI.',
                style: TextStyle(fontSize: 11, color: Colors.white60)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => _showInfo('Profile', 'Profile and account setup will be added next.'),
            icon: const Icon(Icons.account_circle_outlined),
          )
        ],
      ),
      body: IndexedStack(
        index: selectedTab,
        children: [
          _homeContent(),
          _exploreContent(),
          _savedContent(),
          _profileContent(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) => setState(() => selectedTab = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.explore_outlined), label: 'Explore'),
          NavigationDestination(icon: Icon(Icons.bookmark_border), label: 'Saved'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _homeContent() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color(0xFF4C1D95), Color(0xFF172554)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('✨ WELCOME TO ZENOVA', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Text('What will you create today?',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
              SizedBox(height: 8),
              Text('Ideas, creativity, and fun — all in one place.',
                  style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text('Explore Features', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: sections.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12,
            childAspectRatio: 1.05,
          ),
          itemBuilder: (context, index) {
            final feature = sections[index];
            return InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => Navigator.push(context, MaterialPageRoute(
                builder: (_) => FeaturePage(feature: feature),
              )),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF17172B),
                  border: Border.all(color: const Color(0xFF30284B)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(feature.icon, size: 32, color: const Color(0xFFC4B5FD)),
                    Text(feature.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(feature.description, style: const TextStyle(fontSize: 11, color: Colors.white60)),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _exploreContent() => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Text('Explore ZENOVA', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      ...sections.map((f) => Card(
        color: const Color(0xFF17172B),
        child: ListTile(
          leading: Icon(f.icon, color: const Color(0xFFC4B5FD)),
          title: Text(f.name),
          subtitle: Text(f.description),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FeaturePage(feature: f))),
        ),
      )),
    ],
  );

  Widget _savedContent() => const Center(
    child: Padding(
      padding: EdgeInsets.all(24),
      child: Text('Your saved creations will appear here in a future version.',
          textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
    ),
  );

  Widget _profileContent() => Center(
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.account_circle, size: 72, color: Color(0xFFC4B5FD)),
      const SizedBox(height: 12),
      const Text('ZENOVA Profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Account setup will be added in the next build.', style: TextStyle(color: Colors.white60)),
      const SizedBox(height: 16),
      FilledButton(onPressed: () => _showInfo('Coming soon', 'Sign in and account features are planned next.'),
          child: const Text('Account setup')),
    ]),
  );

  void _showInfo(String title, String message) {
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text(title), content: Text(message),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
    ));
  }
}

class _Feature {
  final String name;
  final String description;
  final IconData icon;
  const _Feature(this.name, this.description, this.icon);
}

class FeaturePage extends StatelessWidget {
  final _Feature feature;
  const FeaturePage({super.key, required this.feature});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(feature.name)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(feature.icon, size: 64, color: const Color(0xFFC4B5FD)),
            const SizedBox(height: 18),
            Text(feature.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(feature.description, textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 18),
            const Text('This section is a starter screen. AI services, games, sharing, and saving need to be connected.',
                textAlign: TextAlign.center, style: TextStyle(color: Colors.white54)),
          ]),
        ),
      ),
    );
  }
}
