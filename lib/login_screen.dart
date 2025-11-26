import 'package:flutter/material.dart';

typedef SubmitCallback = Future<void> Function(String email, String password);

class LoginScreen extends StatefulWidget {
  final SubmitCallback? onSubmit;
  const LoginScreen({Key? key, this.onSubmit}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtl = TextEditingController();
  final _passCtl = TextEditingController();
  bool _isSubmitting = false;

  bool get _isValid {
    final email = _emailCtl.text;
    final pass = _passCtl.text;
    final emailValid = RegExp(r"^[^@]+@[^@]+\.[^@]+").hasMatch(email);
    return email.isNotEmpty && pass.isNotEmpty && emailValid;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    try {
      if (widget.onSubmit != null) {
        await widget.onSubmit!(_emailCtl.text, _passCtl.text);
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  void dispose() {
    _emailCtl.dispose();
    _passCtl.dispose();
    super.dispose();
  }

  String? _validateEmail(String? v) {
    if (v == null || v.isEmpty) return 'Email is required';
    if (!RegExp(r"^[^@]+@[^@]+\.[^@]+").hasMatch(v)) return 'Enter a valid email';
    return null;
  }

  String? _validatePass(String? v) {
    if (v == null || v.isEmpty) return 'Password is required';
    if (v.length < 4) return 'Password too short';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  key: const Key('emailField'),
                  controller: _emailCtl,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: _validateEmail,
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('passwordField'),
                  controller: _passCtl,
                  decoration: const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  validator: _validatePass,
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  key: const Key('submitButton'),
                  onPressed: _isValid && !_isSubmitting ? _submit : null,
                  child: _isSubmitting ? const CircularProgressIndicator() : const Text('Sign in'),
                ),
              ],
            ),
          ),
        ),
    );
  }
}
