
import 'package:flutter/material.dart';

void main() => runApp(const ZenovaApp());

const bg = Color(0xFF0C0B18);
const panel = Color(0xFF171629);
const purple = Color(0xFF9B72F5);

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
  int selected = 0;

  @override
  Widget build(BuildContext context) {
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
      ),
      body: selected == 0
          ? homeContent()
          : selected == 1
              ? const ChatPage()
              : Center(
                  child: Text(
                    selected == 2 ? 'Saved Items' : 'Your Profile',
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF211F29),
        selectedIndex: selected,
        onDestinationSelected: (i) {
          setState(() => selected = i);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget homeContent() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            gradient: const LinearGradient(
              colors: [Color(0xFF5421A0), Color(0xFF20275D)],
            ),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('✨ WELCOME TO ZENOVA',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 22),
              Text(
                'What will you create today?',
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15),
              Text('Ideas, creativity, and fun — all in one place.'),
            ],
          ),
        ),
        const SizedBox(height: 30),
        const Text('Explore Features',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 18),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            feature('AI Chat', Icons.smart_toy, 'Ask questions and get answers.', 0),
            feature('AI Creator', Icons.auto_awesome, 'Create stories and prompts.', 1),
            feature('Fun Zone', Icons.sports_esports, 'Quizzes and mini games.', 2),
            feature('Idea Lab', Icons.lightbulb, 'Turn thoughts into plans.', 3),
          ],
        ),
      ],
    );
  }

  Widget feature(String name, IconData icon, String description, int index) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width - 54) / 2,
      height: 165,
      child: Card(
        color: panel,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () {
            if (index == 0) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ChatPage()),
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FeaturePage(title: name, icon: icon),
                ),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: purple, size: 35),
                const Spacer(),
                Text(name,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(description,
                    style: const TextStyle(color: Colors.white60)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();
  final messages = <Map<String, String>>[
    {
      'role': 'bot',
      'text': 'Hello! Welcome to ZENOVA AI. How can I help you today?'
    }
  ];

  void sendMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add({'role': 'user', 'text': text});
      messages.add({
        'role': 'bot',
        'text':
            'Thanks for your message! This is the ZENOVA demo chat. Real AI connection will be added in the next step.'
      });
    });

    controller.clear();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ZENOVA AI Chat'),
        backgroundColor: bg,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                final isUser = message['role'] == 'user';

                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 7),
                    padding: const EdgeInsets.all(14),
                    constraints: const BoxConstraints(maxWidth: 290),
                    decoration: BoxDecoration(
                      color: isUser ? const Color(0xFF56349A) : panel,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Text(message['text']!),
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
                        hintText: 'Ask ZENOVA anything...',
                        filled: true,
                        fillColor: panel,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onSubmitted: (_) => sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: sendMessage,
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FeaturePage extends StatelessWidget {
  final String title;
  final IconData icon;

  const FeaturePage({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: purple, size: 65),
            const SizedBox(height: 20),
            Text(title,
                style: const TextStyle(
                    fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('This feature will be developed next.'),
          ],
        ),
      ),
    );
  }
}
