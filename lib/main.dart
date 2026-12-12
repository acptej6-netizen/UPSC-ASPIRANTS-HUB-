
import 'package:flutter/material.dart';

void main() => runApp(const UPSCHub());

class UPSCHub extends StatelessWidget {
  const UPSCHub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UPSC Aspirants Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const HubHome(),
    );
  }
}

class HubHome extends StatefulWidget {
  const HubHome({super.key});

  @override
  State<HubHome> createState() => _HubHomeState();
}

class _HubHomeState extends State<HubHome> {
  String page = 'Home';
  int plan = 199;
  String subject = 'Polity';
  String optional = 'PSIR';
  String hack = 'Elimination';
  String quizAnswer = '';

  void go(String destination) {
    setState(() => page = destination);
  }

  Widget menu(String name, IconData icon) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.indigo),
        title: Text(name),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => go(name),
      ),
    );
  }

  Widget home() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Welcome, Future Officer!',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Text('Learn • Practice • Achieve'),
        const SizedBox(height: 16),
        menu('Notes', Icons.menu_book),
        menu('Current Affairs', Icons.newspaper),
        menu('Tests', Icons.quiz),
        menu('Essay', Icons.edit_note),
        menu('Optional', Icons.library_books),
        menu('Prelims Hacks', Icons.lightbulb),
        menu('Mentorship', Icons.people),
        menu('Subscriptions', Icons.workspace_premium),
        menu('Owner Dashboard', Icons.admin_panel_settings),
      ],
    );
  }

  Widget notes() {
    return ListView(
      children: [
        for (final s in [
          'Polity',
          'History',
          'Geography',
          'Economy',
          'Environment',
          'Science & Technology',
          'Ethics',
        ])
          ListTile(
            leading: const Icon(Icons.book),
            title: Text(s),
            selected: subject == s,
            onTap: () => setState(() => subject = s),
          ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            '$UPSC Notes: Indian Polity, History, Geography, Economy, Environment and Science.',
          ),
        ),
      ],
    );
  }

  Widget affairs() {
    return ListView(
      children: [
        for (final item in [
          'Daily Current Affairs',
          'Monthly Magazine',
          'PIB Updates',
          'Government Schemes',
          'Editorial Analysis',
        ])
          ListTile(
            leading: const Icon(Icons.newspaper),
            title: Text(item),
            subtitle: const Text('Content pending'),
          ),
      ],
    );
  }

  Widget tests() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Demo Polity Quiz',
          style: TextStyle(fontSize: 22),
        ),
        const SizedBox(height: 12),
        const Text(
          'Which Article guarantees equality '
          'before the law?',
        ),
        for (final answer in [
          'Article 14',
          'Article 19',
          'Article 21',
          'Article 32',
        ])
          RadioListTile<String>(
            title: Text(answer),
            value: answer,
            groupValue: quizAnswer,
            onChanged: (value) {
              setState(() => quizAnswer = value ?? '');
            },
          ),
        if (quizAnswer.isNotEmpty)
          Text(
            quizAnswer == 'Article 14'
                ? 'Correct!'
                : 'Correct answer: Article 14',
          ),
        const Divider(),
        const Text(
          'Full mock tests and CSAT modules '
          'will be added later.',
        ),
      ],
    );
  }

  Widget essay() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text(
          'Essay Writing Practice',
          style: TextStyle(fontSize: 22),
        ),
        ListTile(title: Text('Philosophical Essays')),
        ListTile(title: Text('Social Issues')),
        ListTile(title: Text('Governance')),
        ListTile(title: Text('Previous Year Essays')),
        SizedBox(height: 12),
        TextField(
          maxLines: 8,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Write your essay...',
          ),
        ),
        Text('Demo only. Text is not saved online.'),
      ],
    );
  }

  Widget optionals() {
    return ListView(
      children: [
        for (final s in [
          'PSIR',
          'Sociology',
          'Geography',
          'History',
        ])
          ListTile(
            leading: const Icon(Icons.library_books),
            title: Text(s),
            subtitle: const Text('Paper I • Paper II • PYQs'),
            selected: optional == s,
            onTap: () => setState(() => optional = s),
          ),
      ],
    );
  }

  Widget hacks() {
    return ListView(
      children: [
        const ListTile(
          leading: Icon(Icons.lock),
          title: Text('Premium Prelims Hacks'),
        ),
        for (final h in [
          'Elimination',
          'Time Management',
          'Study Hacks',
        ])
          RadioListTile<String>(
            title: Text(h),
            value: h,
            groupValue: hack,
            onChanged: (value) {
              setState(() => hack = value ?? hack);
            },
          ),
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Detailed tricks and PYQ practice '
            'will be added later. Option patterns '
            'cannot guarantee correct answers.',
          ),
        ),
      ],
    );
  }

  Widget mentorship() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text(
          'One-to-One Mentorship',
          style: TextStyle(fontSize: 22),
        ),
        Card(
          child: ListTile(
            title: Text('5 Sessions / Month'),
            subtitle: Text(
              '10-15 minutes each\n'
              '₹299 yearly plan',
            ),
          ),
        ),
        SizedBox(height: 12),
        TextField(
          maxLines: 4,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Ask your mentor',
          ),
        ),
        SizedBox(height: 12),
        Text(
          'Mentor booking and doubt submission '
          'are not connected yet.',
        ),
      ],
    );
  }

  Widget subscriptions() {
    final plans = <int, String>{
      99: 'UPSC Launchpad - Foundation',
      199: 'Mains Edge - Notes + Current Affairs',
      299: 'Final Interview Plus - Notes, '
          'Current Affairs, Doubt Clearing '
          'and 5 Mentorship Sessions / Month',
    };

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Yearly Subscription Plans',
          style: TextStyle(fontSize: 22),
        ),
        for (final entry in plans.entries)
          RadioListTile<int>(
            title: Text('₹${entry.key} / Year'),
            subtitle: Text(entry.value),
            value: entry.key,
            groupValue: plan,
            onChanged: (value) {
              setState(() => plan = value ?? plan);
            },
          ),
        const Divider(),
        Text('Selected Plan: ₹$plan / year'),
        const SizedBox(height: 12),
        const Text(
          'Payment integration pending. '
          'No real payments are enabled.',
        ),
      ],
    );
  }

  Widget admin() {
    return ListView(
      children: const [
        ListTile(
          leading: Icon(Icons.shield),
          title: Text('Owner Dashboard Preview'),
        ),
        ListTile(
          leading: Icon(Icons.people),
          title: Text('Manage Users'),
        ),
        ListTile(
          leading: Icon(Icons.payments),
          title: Text('Payment Transactions'),
        ),
        ListTile(
          leading: Icon(Icons.qr_code),
          title: Text('Payment QR Settings'),
        ),
        ListTile(
          leading: Icon(Icons.calendar_month),
          title: Text('Mentor Sessions'),
        ),
        ListTile(
          leading: Icon(Icons.upload_file),
          title: Text('Upload Notes'),
        ),
        ListTile(
          leading: Icon(Icons.bar_chart),
          title: Text('Revenue Reports'),
        ),
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'This is a public design preview, '
            'not a protected admin dashboard. '
            'Secure owner login and payment '
            'verification must be implemented '
            'before handling real data.',
          ),
        ),
      ],
    );
  }

  Widget content() {
    switch (page) {
      case 'Notes':
        return notes();
      case 'Current Affairs':
        return affairs();
      case 'Tests':
        return tests();
      case 'Essay':
        return essay();
      case 'Optional':
        return optionals();
      case 'Prelims Hacks':
        return hacks();
      case 'Mentorship':
        return mentorship();
      case 'Subscriptions':
        return subscriptions();
      case 'Owner Dashboard':
        return admin();
      default:
        return home();
    }
  }

  @override
  Widget build(BuildContext context) {
    const tabs = [
      'Home',
      'Notes',
      'Tests',
      'Mentorship',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('UPSC Aspirants Hub'),
        backgroundColor: Colors.indigo.shade100,
        leading: page == 'Home'
            ? null
            : IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => go('Home'),
              ),
      ),
      body: content(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tabs.contains(page)
            ? tabs.indexOf(page)
            : 0,
        onDestinationSelected: (index) {
          go(tabs[index]);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.book),
            label: 'Notes',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz),
            label: 'Tests',
          ),
          NavigationDestination(
            icon: Icon(Icons.people),
            label: 'Mentor',
          ),
        ],
      ),
    );
  }
}
