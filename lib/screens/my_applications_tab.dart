import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/application_provider.dart';
import '../providers/language_provider.dart';
import '../models/application_model.dart';

class MyApplicationsTab extends StatelessWidget {
  const MyApplicationsTab({super.key});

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
    final auth = context.watch<AuthProvider>();
    final applications = context.read<ApplicationProvider>();
    final lang = context.watch<LanguageProvider>();
    final uid = auth.user?.uid ?? '';
    final mutedColor = Theme.of(context).textTheme.bodySmall?.color;

    return StreamBuilder<List<ApplicationModel>>(
      stream: applications.byStudentStream(uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final apps = snapshot.data ?? [];
        if (apps.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                lang.t('no_applied'),
                textAlign: TextAlign.center,
                style: TextStyle(color: mutedColor, fontSize: 15),
              ),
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
              shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(app.opportunityTitle,
                              style: const TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 4),
                          Text('${app.matchScore}% ${lang.t('match')}',
                              style:
                                  TextStyle(color: mutedColor, fontSize: 13)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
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
              ),
            );
          },
        );
      },
    );
  }
}