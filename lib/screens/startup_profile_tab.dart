import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../providers/auth_provider.dart';

class StartupProfileTab extends StatefulWidget {
  const StartupProfileTab({super.key});

  @override
  State<StartupProfileTab> createState() => _StartupProfileTabState();
}

class _StartupProfileTabState extends State<StartupProfileTab> {
  final _bio = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _bio.text = context.read<AuthProvider>().user?.bio ?? '';
  }

  @override
  void dispose() {
    _bio.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    await context.read<AuthProvider>().updateBio(_bio.text.trim());
    if (mounted) {
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile saved!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.user;
    if (user == null) return const SizedBox();

    final mutedColor = Theme.of(context).textTheme.bodySmall?.color;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(user.name,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.w800)),
              ),
              // Live verified badge — reads the real value from Firestore
              StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .doc(user.uid)
                    .snapshots(),
                builder: (context, snapshot) {
                  final data =
                      snapshot.data?.data() as Map<String, dynamic>?;
                  final verified = data?['verified'] ?? false;

                  return Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: verified
                          ? const Color(0xFF1B7A3E) // green
                          : Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          verified
                              ? Icons.verified
                              : Icons.verified_outlined,
                          size: 14,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          verified ? 'Verified' : 'Not verified',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(user.email,
              style: TextStyle(color: mutedColor, fontSize: 14)),
          const SizedBox(height: 28),

          const Text('About your team',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('Tell athletes what your team or club is about.',
              style: TextStyle(color: mutedColor, fontSize: 13)),
          const SizedBox(height: 14),

          TextField(
            controller: _bio,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'e.g. ALU FC — competitive football team on campus.',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),

          Center(
            child: ElevatedButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : const Text('Save profile'),
            ),
          ),
        ],
      ),
    );
  }
}