
import 'package:flutter/material.dart';

void main() {
  runApp(const ZenovaApp());
}

const Color bg = Color(0xFF0C0B18);
const Color panel = Color(0xFF171629);
const Color purple = Color(0xFFB972F5);
const Color white = Color(0xFFF5F2FF);

class ZenovaApp extends StatelessWidget {
  const ZenovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZENOVA AI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  int tokens = 150;
  final List<String> saved = [];

  void notify(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void openFeature(String name) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FeaturePage(
          name: name,
          onSave: (item) {
            setState(() => saved.add(item));
          },
          onNotify: notify,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      home(),
      explore(),
      savedPage(),
      profile(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ZENOVA AI',
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Your World. Your Ideas. Your AI.',
                style: TextStyle(fontSize: 12, color: Colors.white60)),
          ],
        ),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text('✨ $tokens',
                  style: const TextStyle(color: purple)),
            ),
          ),
        ],
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF211F29),
        selectedIndex: tab,
        onDestinationSelected: (value) {
          setState(() => tab = value);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.explore), label: 'Explore'),
          NavigationDestination(icon: Icon(Icons.bookmark), label: 'Saved'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget home() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF5423A1), Color(0xFF202B66)],
            ),
            borderRadius: BorderRadius.circular(28),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('✨ WELCOME TO ZENOVA',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              Text('What will you create today?',
                  style: TextStyle(
                      fontSize: 27, fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              Text('Ideas, creativity, and fun — all in one place.',
                  style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const Text('Explore Features',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.95,
          children: [
            featureCard(Icons.smart_toy, 'AI Chat',
                'Ask questions and get helpful answers.'),
            featureCard(Icons.auto_awesome, 'AI Creator',
                'Create stories and picture prompts.'),
            featureCard(Icons.sports_esports, 'Fun Zone',
                'Quizzes and mini-games.'),
            featureCard(Icons.lightbulb, 'Idea Lab',
                'Turn a thought into a project plan.'),
            featureCard(Icons.movie_creation, 'AI Video',
                'Create video prompts and ideas.'),
            featureCard(Icons.image, 'AI Pictures',
                'Explore creative image ideas.'),
          ],
        ),
      ],
    );
  }

  Widget featureCard(IconData icon, String name, String description) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => openFeature(name),
      child: Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: purple.withOpacity(0.18)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: purple, size: 34),
            const SizedBox(height: 16),
            Text(name,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 9),
            Text(description,
                style: const TextStyle(
                    color: Colors.white60, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget explore() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Explore ZENOVA',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        for (final item in [
          'AI Chat', 'AI Creator', 'AI Pictures',
          'AI Video', 'Fun Zone', 'Idea Lab'
        ])
          ListTile(
            leading: const Icon(Icons.auto_awesome, color: purple),
            title: Text(item),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => openFeature(item),
          ),
      ],
    );
  }

  Widget savedPage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Saved Creations',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        if (saved.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(30),
              child: Text('Your saved creations will appear here.'),
            ),
          ),
        for (final item in saved)
          Card(
            color: panel,
            child: ListTile(
              leading: const Icon(Icons.bookmark, color: purple),
              title: Text(item),
            ),
          ),
      ],
    );
  }

  Widget profile() {
    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        const CircleAvatar(
          radius: 42,
          backgroundColor: panel,
          child: Icon(Icons.person, size: 45, color: purple),
        ),
        const SizedBox(height: 18),
        const Center(
          child: Text('ZENOVA USER',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 25),
        Card(
          color: panel,
          child: ListTile(
            leading: const Icon(Icons.bolt, color: purple),
            title: const Text('Available Tokens'),
            trailing: Text('$tokens'),
          ),
        ),
        const Card(
          color: panel,
          child: ListTile(
            leading: Icon(Icons.workspace_premium, color: purple),
            title: Text('Membership'),
            trailing: Text('Free'),
          ),
        ),
        const Card(
          color: panel,
          child: ListTile(
            leading: Icon(Icons.info_outline, color: purple),
            title: Text('About ZENOVA AI'),
            subtitle: Text('Your World. Your Ideas. Your AI.'),
          ),
        ),
      ],
    );
  }
}

class FeaturePage extends StatefulWidget {
  final String name;
  final Function(String) onSave;
  final Function(String) onNotify;

  const FeaturePage({
    super.key,
    required this.name,
    required this.onSave,
    required this.onNotify,
  });

  @override
  State<FeaturePage> createState() => _FeaturePageState();
}

class _FeaturePageState extends State<FeaturePage> {
  final TextEditingController controller = TextEditingController();
  final List<Map<String, String>> messages = [];
  String result = '';

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void sendMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add({'role': 'You', 'text': text});
      messages.add({
        'role': 'ZENOVA Demo',
        'text': 'Thanks for your message! This is demo mode. '
            'Connect an AI service to receive real AI answers.'
      });
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isChat = widget.name == 'AI Chat';
    final isGame = widget.name == 'Fun Zone';

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        backgroundColor: bg,
      ),
      body: isChat ? chatBody() : otherBody(isGame),
    );
  }

  Widget chatBody() {
    return Column(
      children: [
        Expanded(
          child: messages.isEmpty
              ? const Center(
                  child: Text('✨ Start a conversation with ZENOVA'),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final item = messages[index];
                    return Card(
                      color: panel,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['role']!,
                                style: const TextStyle(
                                    color: purple,
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Text(item['text']!),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'Ask anything...',
                      filled: true,
                      fillColor: panel,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: sendMessage,
                  icon: const Icon(Icons.send, color: purple),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget otherBody(bool isGame) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isGame ? Icons.sports_esports : Icons.auto_awesome,
              color: purple,
              size: 75,
            ),
            const SizedBox(height: 20),
            Text(widget.name,
                style: const TextStyle(
                    fontSize: 27, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(
              isGame
                  ? 'Play a quick quiz and test your knowledge.'
                  : 'Describe your idea and prepare it for AI creation.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white60),
            ),
            const SizedBox(height: 25),
            if (isGame)
              FilledButton.icon(
                onPressed: () {
                  setState(() {
                    result = 'Quiz time! What is the capital of Pakistan?';
                  });
                },
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start Quiz'),
              )
            else ...[
              TextField(
                controller: controller,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Describe your idea...',
                  filled: true,
                  fillColor: panel,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () {
                  if (controller.text.trim().isEmpty) {
                    widget.onNotify('Please write your idea first.');
                    return;
                  }
                  setState(() {
                    result = 'Your prompt: ${controller.text.trim()}';
                  });
                  widget.onNotify(
                    'Demo only: AI generation is not connected yet.',
                  );
                },
                icon: const Icon(Icons.auto_awesome),
                label: const Text('Prepare Creation'),
              ),
            ],
            if (result.isNotEmpty) ...[
              const SizedBox(height: 20),
              Card(
                color: panel,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Text(result),
                ),
              ),
              TextButton.icon(
                onPressed: () {
                  widget.onSave(result);
                  widget.onNotify('Saved successfully!');
                },
                icon: const Icon(Icons.bookmark),
                label: const Text('Save'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
