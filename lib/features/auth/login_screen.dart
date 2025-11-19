import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/widgets/app_text_field.dart';
import '../../main.dart';
import '../../ui/widgets/app_scaffold.dart';
import '../../ui/widgets/primary_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppScaffold(
      gradient: true,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
          Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(Icons.sports_handball, size: 28, color: theme.colorScheme.primary),
                  ),
                  const SizedBox(width: 12),
                  Text('SAI Talent', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                ],
              ).animate().fade(duration: 300.ms).move(begin: const Offset(0, -8), end: Offset.zero),
              const SizedBox(height: 28),
              Text('Welcome Athlete', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text('Login to continue your assessments', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[700])),
              const SizedBox(height: 20),
              AppTextField(controller: _email, label: 'Email'),
              const SizedBox(height: 14),
              AppTextField(controller: _password, label: 'Password', obscure: true),
              if (_error != null) ...[
                const SizedBox(height: 10),
                Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
              ],
              const SizedBox(height: 18),
              PrimaryButton(
                label: 'Login',
                loading: _loading,
                icon: Icons.login,
                onPressed: () async {
                  setState(() {
                    _loading = true;
                    _error = null;
                  });
                  try {
                    await context.read<AppState>().login(_email.text.trim(), _password.text);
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
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/register'),
                child: const Text('New here? Register'),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}