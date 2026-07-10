import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/opportunity_provider.dart';
import '../providers/language_provider.dart';
import '../models/opportunity_model.dart';
import 'applicants_screen.dart';

class MyOpportunitiesTab extends StatelessWidget {
  const MyOpportunitiesTab({super.key});

  Future<void> _confirmDelete(
      BuildContext context, OpportunityModel opp) async {
    final opportunities = context.read<OpportunityProvider>();
    final lang = context.read<LanguageProvider>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(lang.t('delete_opp')),
        content: Text('"${opp.title}"'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(lang.t('cancel')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(lang.t('delete'),
                style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await opportunities.deleteOpportunity(opp.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final opportunities = context.read<OpportunityProvider>();
    final lang = context.watch<LanguageProvider>();
    final uid = auth.user?.uid ?? '';
    final mutedColor = Theme.of(context).textTheme.bodySmall?.color;

    return StreamBuilder<List<OpportunityModel>>(
      stream: opportunities.byStartupStream(uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final opps = snapshot.data ?? [];
        if (opps.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Text(lang.t('no_posted'),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: mutedColor, fontSize: 15)),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: opps.length,
          itemBuilder: (context, i) {
            final opp = opps[i];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                title: Text(opp.title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800)),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(opp.requiredSkills.join(', '),
                      style: TextStyle(fontSize: 13, color: mutedColor)),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon:
                          const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => _confirmDelete(context, opp),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ApplicantsScreen(opportunity: opp),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}