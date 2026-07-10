import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  String _role = 'student';

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.signUp(
      name: _name.text,
      email: _email.text,
      password: _password.text,
      role: _role,
    );
    if (ok && mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final lang = context.watch<LanguageProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(lang.t('join_bvf'))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _name,
                decoration: InputDecoration(labelText: lang.t('full_name')),
                validator: (v) =>
                    v!.trim().isEmpty ? lang.t('name_required') : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(labelText: lang.t('email')),
                validator: (v) {
                  final email = v!.trim();
                  // Requires: name @ domain . ending (at least 2 letters)
                  // Accepts .com, .rw, .gov, .edu, .org, etc.
                  final ok = RegExp(r'^[\w.\-]+@[\w\-]+\.[a-zA-Z]{2,}$')
                      .hasMatch(email);
                  return ok ? null : lang.t('valid_email');
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _password,
                obscureText: true,
                decoration: InputDecoration(labelText: lang.t('password')),
                validator: (v) {
                  final p = v ?? '';
                  final longEnough = p.length >= 6;
                  final hasCapital = RegExp(r'[A-Z]').hasMatch(p);
                  final hasNumber = RegExp(r'\d').hasMatch(p);
                  if (longEnough && hasCapital && hasNumber) return null;
                  return lang.t('password_rule');
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _role,
                decoration: InputDecoration(labelText: lang.t('i_am_a')),
                items: [
                  DropdownMenuItem(
                      value: 'student', child: Text(lang.t('athlete'))),
                  DropdownMenuItem(
                      value: 'startup', child: Text(lang.t('team_club'))),
                ],
                onChanged: (v) => setState(() => _role = v!),
              ),
              const SizedBox(height: 24),
              if (auth.error != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(auth.error!,
                      style: const TextStyle(color: Colors.red)),
                ),
              Center(
                child: ElevatedButton(
                  onPressed: auth.loading ? null : _submit,
                  child: auth.loading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                      : Text(lang.t('signup')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}