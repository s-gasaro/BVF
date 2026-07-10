import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/application_provider.dart';
import '../providers/language_provider.dart';
import '../models/opportunity_model.dart';
import '../models/application_model.dart';

class OpportunityDetail extends StatefulWidget {
  final OpportunityModel opportunity;
  final int matchScore;

  const OpportunityDetail({
    super.key,
    required this.opportunity,
    required this.matchScore,
  });

  @override
  State<OpportunityDetail> createState() => _OpportunityDetailState();
}

class _OpportunityDetailState extends State<OpportunityDetail> {
  bool _applying = false;

  Future<void> _apply() async {
    setState(() => _applying = true);

    final auth = context.read<AuthProvider>();
    final applications = context.read<ApplicationProvider>();
    final lang = context.read<LanguageProvider>();
    final user = auth.user!;

    final application = ApplicationModel(
      id: '',
      opportunityId: widget.opportunity.id,
      opportunityTitle: widget.opportunity.title,
      studentId: user.uid,
      studentName: user.name,
      matchScore: widget.matchScore,
      appliedAt: DateTime.now(),
    );

    await applications.apply(application);

    if (mounted) {
      setState(() => _applying = false);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(lang.t('application_sent'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final opp = widget.opportunity;
    final lang = context.watch<LanguageProvider>();
    final mutedColor = Theme.of(context).textTheme.bodySmall?.color;

    return Scaffold(
      appBar: AppBar(title: Text(lang.t('opportunities'))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(opp.title,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text(opp.startupName,
                style: TextStyle(color: mutedColor, fontSize: 15)),
            const SizedBox(height: 16),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF1B7A3E),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text('${widget.matchScore}% ${lang.t('match')}',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700)),
            ),
            const SizedBox(height: 24),
            Text(lang.t('about_role'),
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(opp.description,
                style: const TextStyle(fontSize: 14, height: 1.5)),
            const SizedBox(height: 24),
            Text(lang.t('required_skills'),
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children:
                  opp.requiredSkills.map((s) => Chip(label: Text(s))).toList(),
            ),
            const SizedBox(height: 36),
            Center(
              child: ElevatedButton(
                onPressed: _applying ? null : _apply,
                child: _applying
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : Text(lang.t('apply_now')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}