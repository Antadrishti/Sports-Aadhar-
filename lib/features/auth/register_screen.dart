import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/widgets/app_text_field.dart';
import '../../main.dart';
import '../../ui/widgets/app_scaffold.dart';
import '../../ui/widgets/primary_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppScaffold(
      appBar: AppBar(title: const Text('Create Account')),
      gradient: true,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            AppTextField(controller: _name, label: 'Full Name'),
            const SizedBox(height: 14),
            AppTextField(controller: _email, label: 'Email'),
            const SizedBox(height: 14),
            AppTextField(controller: _password, label: 'Password', obscure: true),
            const SizedBox(height: 20),
            if (_error != null) Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
            const SizedBox(height: 8),
            PrimaryButton(
              label: 'Register',
              loading: _loading,
              icon: Icons.person_add,
              onPressed: () async {
                setState(() {
                  _loading = true;
                  _error = null;
                });
                try {
                  await context.read<AppState>().register(
                        _name.text.trim(),
                        _email.text.trim(),
                        _password.text,
                      );
                  if (context.mounted) {
                    Navigator.pushReplacementNamed(context, '/home');
                  }
                } catch (e) {
                  setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
                } finally {
                  if (mounted) setState(() => _loading = false);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}