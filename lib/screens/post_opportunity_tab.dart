import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/opportunity_provider.dart';
import '../providers/language_provider.dart';
import '../models/opportunity_model.dart';

class PostOpportunityTab extends StatefulWidget {
  const PostOpportunityTab({super.key});

  @override
  State<PostOpportunityTab> createState() => _PostOpportunityTabState();
}

class _PostOpportunityTabState extends State<PostOpportunityTab> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _skills = TextEditingController();
  bool _posting = false;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _skills.dispose();
    super.dispose();
  }

  Future<void> _post() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _posting = true);

    final auth = context.read<AuthProvider>();
    final opportunities = context.read<OpportunityProvider>();
    final lang = context.read<LanguageProvider>();
    final user = auth.user!;

    final skillList = _skills.text
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    final opportunity = OpportunityModel(
      id: '',
      startupId: user.uid,
      startupName: user.name,
      title: _title.text.trim(),
      description: _description.text.trim(),
      requiredSkills: skillList,
    );

    await opportunities.postOpportunity(opportunity);

    if (mounted) {
      setState(() => _posting = false);
      _title.clear();
      _description.clear();
      _skills.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(lang.t('posted'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _title,
              decoration: InputDecoration(
                labelText: lang.t('opp_title'),
                hintText: 'e.g. Football Striker, Team Coach',
              ),
              validator: (v) =>
                  v!.trim().isEmpty ? lang.t('title_required') : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _description,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: lang.t('description'),
                alignLabelWithHint: true,
              ),
              validator: (v) =>
                  v!.trim().isEmpty ? lang.t('desc_required') : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _skills,
              decoration: InputDecoration(
                labelText: lang.t('required_skills'),
                hintText: 'Speed, Passing, Endurance',
                helperText: lang.t('separate_commas'),
              ),
              validator: (v) =>
                  v!.trim().isEmpty ? lang.t('add_one_skill') : null,
            ),
            const SizedBox(height: 28),
            Center(
              child: ElevatedButton(
                onPressed: _posting ? null : _post,
                child: _posting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : Text(lang.t('post_opportunity')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}