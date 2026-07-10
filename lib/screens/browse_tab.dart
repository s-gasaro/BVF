import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/opportunity_provider.dart';
import '../providers/language_provider.dart';
import '../models/opportunity_model.dart';
import '../utils/match_calculator.dart';
import '../widgets/opportunity_card.dart';
import 'opportunity_detail.dart';

class BrowseTab extends StatelessWidget {
  const BrowseTab({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final opportunities = context.read<OpportunityProvider>();
    final lang = context.watch<LanguageProvider>();
    final mySkills = auth.user?.skills ?? [];
    final mutedColor = Theme.of(context).textTheme.bodySmall?.color;

    return StreamBuilder<List<OpportunityModel>>(
      stream: opportunities.openOpportunitiesStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final opps = snapshot.data ?? [];
        if (opps.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                lang.t('no_opps'),
                textAlign: TextAlign.center,
                style: TextStyle(color: mutedColor, fontSize: 15),
              ),
            ),
          );
        }

        final scored = opps.map((opp) {
          final score = MatchCalculator.score(mySkills, opp.requiredSkills);
          return {'opp': opp, 'score': score};
        }).toList()
          ..sort((a, b) =>
              (b['score'] as int).compareTo(a['score'] as int));

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: scored.length,
          itemBuilder: (context, i) {
            final opp = scored[i]['opp'] as OpportunityModel;
            final score = scored[i]['score'] as int;
            return OpportunityCard(
              opportunity: opp,
              matchScore: score,
              matchLabel: lang.t('match'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OpportunityDetail(
                      opportunity: opp,
                      matchScore: score,
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}