import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';
import 'startup_profile_tab.dart';
import 'post_opportunity_tab.dart';
import 'my_opportunities_tab.dart';

class StartupHome extends StatefulWidget {
  const StartupHome({super.key});

  @override
  State<StartupHome> createState() => _StartupHomeState();
}

class _StartupHomeState extends State<StartupHome> {
  int _index = 0;

  final List<Widget> _tabs = [
    const MyOpportunitiesTab(),
    const PostOpportunityTab(),
    const StartupProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final lang = context.watch<LanguageProvider>();

    final titles = [
      lang.t('my_opportunities'),
      lang.t('post_opportunity'),
      lang.t('my_profile'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_index]),
        actions: [
          TextButton(
            onPressed: () => lang.toggle(),
            child: Text(
              lang.isFrench ? 'EN' : 'FR',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: Theme.of(context).appBarTheme.foregroundColor,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => auth.logOut(),
          ),
        ],
      ),
      body: _tabs[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.work_outline),
            selectedIcon: const Icon(Icons.work),
            label: lang.t('my_roles'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.add_circle_outline),
            selectedIcon: const Icon(Icons.add_circle),
            label: lang.t('post'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: lang.t('profile'),
          ),
        ],
      ),
    );
  }
}