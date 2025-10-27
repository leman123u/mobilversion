import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/contact_api.dart';
import '../data/contact_request.dart';

class ContactPage extends ConsumerStatefulWidget {
  const ContactPage({super.key});
  @override ConsumerState<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends ConsumerState<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _message = TextEditingController();
  bool _loading = false;

  @override void dispose() { _name.dispose(); _email.dispose(); _message.dispose(); super.dispose(); }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final api = ref.read(contactApiProvider);
      await api.send(ContactRequest(
        name: _name.text.trim(),
        email: _email.text.trim(),
        message: _message.text.trim(),
      ));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Message sent ✅')));
      _formKey.currentState!.reset();
      _name.clear(); _email.clear(); _message.clear();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to send: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  InputDecoration _dec(String label) => InputDecoration(labelText: label, border: const OutlineInputBorder());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(controller: _name, decoration: _dec('Name'),
              validator: (v)=> (v==null||v.trim().isEmpty)?'Required':null),
            const SizedBox(height: 12),
            TextFormField(controller: _email, decoration: _dec('Email'),
              keyboardType: TextInputType.emailAddress,
              validator: (v){ final s=(v??'').trim();
                if(s.isEmpty) return 'Required';
                if(!s.contains('@')||!s.contains('.')) return 'Invalid email';
                return null; }),
            const SizedBox(height: 12),
            TextFormField(controller: _message, decoration: _dec('Message'),
              maxLines: 5, validator: (v)=> (v==null||v.trim().length<5)?'Too short':null),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _loading? null : _submit,
                icon: _loading
                  ? const SizedBox(width:18,height:18,child:CircularProgressIndicator(strokeWidth:2))
                  : const Icon(Icons.send),
                label: Text(_loading? 'Sending...' : 'Send'),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
