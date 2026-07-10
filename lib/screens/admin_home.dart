import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';

class AdminHome extends StatelessWidget {
  const AdminHome({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final lang = context.watch<LanguageProvider>();
    final db = FirebaseFirestore.instance;
    final mutedColor = Theme.of(context).textTheme.bodySmall?.color;

    return Scaffold(
      appBar: AppBar(
        title: Text(lang.t('admin_verify')),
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
      body: StreamBuilder<QuerySnapshot>(
        stream: db
            .collection('users')
            .where('role', isEqualTo: 'startup')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(lang.t('no_teams'),
                    style: TextStyle(color: mutedColor, fontSize: 15)),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final data = docs[i].data() as Map<String, dynamic>;
              final id = docs[i].id;
              final name = data['name'] ?? 'Unnamed';
              final email = data['email'] ?? '';
              final verified = data['verified'] ?? false;

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name,
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800)),
                            const SizedBox(height: 2),
                            Text(email,
                                style: TextStyle(
                                    color: mutedColor, fontSize: 13)),
                          ],
                        ),
                      ),
                      if (verified)
                        Chip(
                          avatar: const Icon(Icons.verified,
                              size: 16, color: Colors.white),
                          label: Text(lang.t('verified'),
                              style: const TextStyle(color: Colors.white)),
                          backgroundColor: const Color(0xFF1B7A3E),
                        )
                      else
                        ElevatedButton(
                          onPressed: () => db
                              .collection('users')
                              .doc(id)
                              .update({'verified': true}),
                          child: Text(lang.t('verify')),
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
}