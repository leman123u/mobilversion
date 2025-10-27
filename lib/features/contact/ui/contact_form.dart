import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/contact_api.dart';
import '../data/contact_request.dart';

class ContactForm extends ConsumerStatefulWidget {
  const ContactForm({super.key, this.compact = false});

  /// Mobil/Tablet üçün sıx (compact) layout
  final bool compact;

  @override
  ConsumerState<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends ConsumerState<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _message = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _loading = true);
    try {
      final api = ref.read(contactApiProvider);
      await api.send(ContactRequest(
        name: _name.text.trim(),
        email: _email.text.trim(),
        message: _message.text.trim(),
      ));
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Message sent ✅')));
      _formKey.currentState!.reset();
      _name.clear();
      _email.clear();
      _message.clear();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Failed to send: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  // 🔧 Yazını "bir az yuxarı" göstərmək üçün: isDense + tənzimlənmiş padding
  InputDecoration _dec(String label, {String? hint, bool multiline = false}) {
    final radius = BorderRadius.circular(widget.compact ? 12 : 16);
    return InputDecoration(
      labelText: label,
      hintText: hint,
      isDense: true,                     // hər yerdə yığcamlıq və düzgün dikey hizalama
      alignLabelWithHint: multiline,     // textarea label-i üçün
      contentPadding: EdgeInsets.fromLTRB(
        14,
        multiline ? 12 : 8,              // ↑ üstü bir az çox → mətn yuxarıda görünür
        14,
        multiline ? 10 : 6,              // ↓ altı bir az az
      ),
      border: OutlineInputBorder(borderRadius: radius),
      enabledBorder: OutlineInputBorder(borderRadius: radius),
      focusedBorder: OutlineInputBorder(borderRadius: radius),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vGap = SizedBox(height: widget.compact ? 8 : 12);
    final bigGap = SizedBox(height: widget.compact ? 12 : 16);

    return AutofillGroup(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _name,
              decoration: _dec('Name', hint: 'Your full name'),
              textAlignVertical: TextAlignVertical.center,   // single-line: yuxarıya yaxın
              autofillHints: const [AutofillHints.name],
              textInputAction: TextInputAction.next,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
            ),
            vGap,
            TextFormField(
              controller: _email,
              decoration: _dec('Email', hint: 'you@example.com'),
              keyboardType: TextInputType.emailAddress,
              textAlignVertical: TextAlignVertical.center,
              autofillHints: const [AutofillHints.email],
              textInputAction: TextInputAction.next,
              validator: (v) {
                final s = (v ?? '').trim();
                if (s.isEmpty) return 'Required';
                if (!s.contains('@') || !s.contains('.')) return 'Invalid email';
                return null;
              },
              onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
            ),
            vGap,
            TextFormField(
              controller: _message,
              decoration: _dec('Message',
                  hint: 'Write your message...', multiline: true),
              textAlignVertical: TextAlignVertical.top,       // textarea: yuxarıdan başlasın
              minLines: widget.compact ? 4 : 5,
              maxLines: widget.compact ? 6 : 7,
              textInputAction: TextInputAction.send,
              validator: (v) =>
                  (v == null || v.trim().length < 5) ? 'Too short' : null,
              onFieldSubmitted: (_) {
                if (!_loading) _submit();
              },
            ),
            bigGap,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, widget.compact ? 42 : 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _loading ? null : _submit,
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.send),
                label: Text(_loading ? 'Sending...' : 'Send'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
