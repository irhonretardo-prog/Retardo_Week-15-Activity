import 'package:flutter/material.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  String? _checkName(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Full name is required.' : null;

  String? _checkEmail(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return 'Email address is required.';
    final at = s.indexOf('@');
    if (at <= 0 || at != s.lastIndexOf('@')) return 'Enter a valid email with @.';
    final domain = s.substring(at + 1);
    if (!domain.contains('.') || domain.startsWith('.') || domain.endsWith('.')) {
      return 'Enter a valid domain (e.g., member@apex.com).';
    }
    return null;
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.pushNamed(
      context,
      '/confirmation',
      arguments: {
        'fullName': _nameCtrl.text.trim(),
        'email': _emailCtrl.text.trim(),
      },
    );
  }

  InputDecoration _fieldStyle(String hint) => InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 13.5),
        filled: true,
        fillColor: const Color(0xFF2A2F38),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('APEX Member Registration'),
        backgroundColor: const Color(0xFF16191F),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'APEX - WORKOUT PLANNER',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF9CA3AF), letterSpacing: 1.4),
                ),
                const SizedBox(height: 8),
                Text(
                  'CREATE YOUR\nMEMBER PROFILE',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(height: 1.2),
                ),
                const SizedBox(height: 20),
                const Row(
                  children: [
                    Expanded(child: _TagCard(icon: Icons.fitness_center_rounded, tag: 'STRENGTH')),
                    SizedBox(width: 10),
                    Expanded(child: _TagCard(icon: Icons.bolt_rounded, tag: 'POWER')),
                    SizedBox(width: 10),
                    Expanded(child: _TagCard(icon: Icons.timer_rounded, tag: 'STAMINA')),
                  ],
                ),
                const SizedBox(height: 22),
                TextFormField(
                  controller: _nameCtrl,
                  textInputAction: TextInputAction.next,
                  style: const TextStyle(color: Colors.white, fontSize: 13.5),
                  decoration: _fieldStyle('Enter Full Name'),
                  validator: _checkName,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _submit(),
                  style: const TextStyle(color: Colors.white, fontSize: 13.5),
                  decoration: _fieldStyle('Enter Email Address'),
                  validator: _checkEmail,
                ),
                const SizedBox(height: 22),
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC8E600),
                      foregroundColor: const Color(0xFF14171C),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text('SUBMIT', style: Theme.of(context).textTheme.labelLarge),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TagCard extends StatelessWidget {
  const _TagCard({required this.icon, required this.tag});
  final IconData icon;
  final String tag;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 116,
      decoration: BoxDecoration(color: const Color(0xFF2A2F38), borderRadius: BorderRadius.circular(16)),
      child: Stack(
        children: [
          Center(child: Icon(icon, size: 36, color: Colors.white70)),
          Positioned(
            left: 10,
            bottom: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: BoxDecoration(color: const Color(0xFFC8E600), borderRadius: BorderRadius.circular(6)),
              child: Text(
                tag,
                style: const TextStyle(fontSize: 9.5, fontWeight: FontWeight.w900, color: Color(0xFF14171C)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}