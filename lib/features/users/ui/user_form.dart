import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/users_api.dart';
import '../data/user.dart';

class UserForm extends ConsumerStatefulWidget {
  const UserForm({super.key});
  @override
  ConsumerState<UserForm> createState() => _UserFormState();
}

class _UserFormState extends ConsumerState<UserForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _password = TextEditingController();
  final _profession = TextEditingController();
  final _socialLinks = TextEditingController();
  final _experience = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _name.dispose();
    _password.dispose();
    _profession.dispose();
    _socialLinks.dispose();
    _experience.dispose();
    super.dispose();
  }

  InputDecoration _dec(String label, {String? hint}) =>
      InputDecoration(labelText: label, hintText: hint, border: const OutlineInputBorder());

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final api = ref.read(usersApiProvider);
      await api.create(
        User(
          // id göndərmirik
          name: _name.text.trim(),
          password: _password.text.trim().isEmpty ? null : _password.text.trim(),
          profession: _profession.text.trim().isEmpty ? null : _profession.text.trim(),
          socialLinks: _socialLinks.text.trim().isEmpty ? null : _socialLinks.text.trim(),
          experience: _experience.text.trim().isEmpty ? null : _experience.text.trim(),
        ),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User created ✅')),
      );
      _formKey.currentState!.reset();
      _name.clear();
      _password.clear();
      _profession.clear();
      _socialLinks.clear();
      _experience.clear();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to create: $e')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _name,
            decoration: _dec('Name'),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _password,
            decoration: _dec('Password (optional)'),
            obscureText: true,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _profession,
            decoration: _dec('Profession (optional)'),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _socialLinks,
            decoration: _dec('Social links (optional)', hint: 'https://...'),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _experience,
            decoration: _dec('Experience (optional)', hint: 'e.g. 3 years'),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _loading ? null : _submit,
              icon: _loading
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.save_outlined),
              label: Text(_loading ? 'Saving...' : 'Create'),
            ),
          ),
        ],
      ),
    );
  }
}
