import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/application_provider.dart';
import '../providers/language_provider.dart';
import '../models/opportunity_model.dart';
import '../models/application_model.dart';

class ApplicantsScreen extends StatelessWidget {
  final OpportunityModel opportunity;

  const ApplicantsScreen({super.key, required this.opportunity});

  Color _statusColor(String status) {
    switch (status) {
      case 'accepted':
        return const Color(0xFF1B7A3E);
      case 'rejected':
        return Colors.red.shade400;
      case 'interview':
        return const Color(0xFFB98900);
      case 'shortlisted':
        return Colors.blue.shade600;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final applications = context.read<ApplicationProvider>();
    final lang = context.watch<LanguageProvider>();
    final mutedColor = Theme.of(context).textTheme.bodySmall?.color;

    return Scaffold(
      appBar: AppBar(title: Text(opportunity.title)),
      body: StreamBuilder<List<ApplicationModel>>(
        stream: applications.byOpportunityStream(opportunity.id),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final apps = snapshot.data ?? [];
          if (apps.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(lang.t('no_applicants'),
                    style: TextStyle(color: mutedColor, fontSize: 15)),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: apps.length,
            itemBuilder: (context, i) {
              final app = apps[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(app.studentName,
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800)),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1B7A3E),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text('${app.matchScore}% ${lang.t('match')}',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text('${lang.t('status')}: ',
                              style: TextStyle(
                                  color: mutedColor, fontSize: 13)),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: _statusColor(app.status),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(app.status,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        children: [
                          _actionButton(context, applications, app.id,
                              'shortlisted', lang.t('shortlist')),
                          _actionButton(context, applications, app.id,
                              'interview', lang.t('interview')),
                          _actionButton(context, applications, app.id,
                              'accepted', lang.t('accept')),
                          _actionButton(context, applications, app.id,
                              'rejected', lang.t('reject')),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _actionButton(BuildContext context, ApplicationProvider provider,
      String appId, String status, String label) {
    return OutlinedButton(
      onPressed: () => provider.updateStatus(appId, status),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        visualDensity: VisualDensity.compact,
      ),
      child: Text(label, style: const TextStyle(fontSize: 12)),
    );
  }
}