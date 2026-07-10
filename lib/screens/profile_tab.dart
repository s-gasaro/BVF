import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  final _skillController = TextEditingController();

  @override
  void dispose() {
    _skillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final lang = context.watch<LanguageProvider>();
    final user = auth.user;
    if (user == null) return const SizedBox();

    final mutedColor = Theme.of(context).textTheme.bodySmall?.color;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(user.name,
              style:
                  const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(user.email, style: TextStyle(color: mutedColor, fontSize: 14)),
          const SizedBox(height: 28),
          Text(lang.t('my_skills'),
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(lang.t('skills_hint'),
              style: TextStyle(color: mutedColor, fontSize: 13)),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: user.skills
                .map((skill) => Chip(
                      label: Text(skill),
                      onDeleted: () => auth.removeSkill(skill),
                    ))
                .toList(),
          ),
          if (user.skills.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(lang.t('no_skills'),
                  style: TextStyle(color: mutedColor)),
            ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _skillController,
                  decoration: InputDecoration(
                    labelText: lang.t('add_skill'),
                    hintText: 'e.g. Speed, Dribbling',
                  ),
                  onSubmitted: (_) => _add(auth),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: () => _add(auth),
                icon: const Icon(Icons.add),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _add(AuthProvider auth) {
    auth.addSkill(_skillController.text);
    _skillController.clear();
  }
}