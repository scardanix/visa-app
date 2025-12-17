import 'package:flutter/material.dart';
import '../models/country.dart';

class VisaApplicationFormScreen extends StatefulWidget {
  static const routeName = '/application';
  final Country country;
  const VisaApplicationFormScreen({super.key, required this.country});

  @override
  State<VisaApplicationFormScreen> createState() => _VisaApplicationFormScreenState();
}

class _VisaApplicationFormScreenState extends State<VisaApplicationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullName = TextEditingController();
  final _passport = TextEditingController();
  final _dob = TextEditingController();
  final _email = TextEditingController();

  @override
  void dispose() {
    _fullName.dispose();
    _passport.dispose();
    _dob.dispose();
    _email.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Submitted'),
        content: Text('Application for ${widget.country.name} saved (demo).'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Apply • ${widget.country.name}', style: const TextStyle(fontWeight: FontWeight.w800))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _Field(
                label: 'Full name',
                controller: _fullName,
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter your full name' : null,
              ),
              const SizedBox(height: 12),
              _Field(
                label: 'Passport number',
                controller: _passport,
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter passport number' : null,
              ),
              const SizedBox(height: 12),
              _Field(
                label: 'Date of birth',
                hint: 'YYYY-MM-DD',
                controller: _dob,
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter date of birth' : null,
              ),
              const SizedBox(height: 12),
              _Field(
                label: 'Email',
                controller: _email,
                validator: (v) => (v == null || !v.contains('@')) ? 'Enter valid email' : null,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Submit'),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const _Field({required this.label, this.hint, required this.controller, this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      ),
    );
  }
}
