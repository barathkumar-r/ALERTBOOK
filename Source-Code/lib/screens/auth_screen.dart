import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import '../design_system/components.dart';
import '../design_system/tokens.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({
    super.key,
    this.initialRegister = false,
    required this.onAuthenticated,
  });

  final bool initialRegister;
  final void Function(Map<String, dynamic> user, String token) onAuthenticated;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _displayNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  late bool _isRegister;
  bool _submitting = false;
  String? _serverError;

  static final _emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  static final _usernameRegex = RegExp(r'^[a-zA-Z0-9_]{3,24}$');

  @override
  void initState() {
    super.initState();
    _isRegister = widget.initialRegister;
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _displayNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _submitting = true;
      _serverError = null;
    });

    final endpoint = _isRegister ? '/api/auth/register' : '/api/auth/login';
    final uri = Uri.parse('http://10.0.2.2:4000$endpoint');
    final client = HttpClient();

    try {
      final request = await client.postUrl(uri);
      request.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      request.write(jsonEncode({
        'username': _usernameController.text.trim(),
        'displayName': _displayNameController.text.trim(),
        'email': _emailController.text.trim(),
        'password': _passwordController.text,
      }));
      final response = await request.close();
      final body = await response.transform(utf8.decoder).join();
      final data = jsonDecode(body) as Map<String, dynamic>;

      if (response.statusCode >= 400) {
        setState(() => _serverError = data['error'] as String? ?? 'Authentication failed.');
        return;
      }

      widget.onAuthenticated(
        data['user'] as Map<String, dynamic>,
        data['token'] as String,
      );
    } catch (_) {
      setState(() => _serverError = 'Unable to reach Alterbook server.');
    } finally {
      client.close();
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
      ),
      body: ResponsiveScaffoldBody(
        child: SingleChildScrollView(
          child: AlterCard(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _isRegister ? 'Create account' : 'Sign in to Alterbook',
                    style: AppTypography.h2,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _isRegister
                        ? 'Join Alterbook across web and mobile.'
                        : 'Welcome back. Enter your credentials.',
                    style: AppTypography.caption,
                  ),
                  if (_serverError != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.red.withValues(alpha: 0.4)),
                      ),
                      child: Text(
                        _serverError!,
                        style: const TextStyle(color: Color(0xFFFCA5A5), fontSize: 12),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  if (_isRegister) ...[
                    _buildField(
                      controller: _usernameController,
                      label: 'Username',
                      hint: 'alex_dev',
                      validator: (v) {
                        if (v == null || !_usernameRegex.hasMatch(v.trim())) {
                          return '3-24 chars (letters, numbers, underscores)';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    _buildField(
                      controller: _displayNameController,
                      label: 'Display Name',
                      hint: 'Alex Rivera',
                      validator: (v) {
                        if (v == null || v.trim().length < 2) {
                          return 'Display name must be at least 2 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                  ],
                  _buildField(
                    controller: _emailController,
                    label: 'Email',
                    hint: 'alex@example.com',
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || !_emailRegex.hasMatch(v.trim())) {
                        return 'Enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  _buildField(
                    controller: _passwordController,
                    label: 'Password',
                    hint: 'At least 8 characters',
                    obscureText: true,
                    validator: (v) {
                      if (v == null || v.length < 8) {
                        return 'Password must be at least 8 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 22),
                  AlterButton(
                    label: _submitting
                        ? 'Please wait...'
                        : (_isRegister ? 'Create account' : 'Sign in'),
                    onPressed: _submitting ? () {} : _submit,
                  ),
                  const SizedBox(height: 14),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _isRegister = !_isRegister;
                        _serverError = null;
                      });
                    },
                    child: Text(
                      _isRegister
                          ? 'Already have an account? Sign in'
                          : "Don't have an account? Create one",
                      style: const TextStyle(color: AppColors.brandSoftText),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String? Function(String?) validator,
    bool obscureText = false,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
        hintStyle: const TextStyle(color: Color(0xFF475569), fontSize: 13),
        filled: true,
        fillColor: AppColors.bgCanvas,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.borderStrong),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.borderStrong),
        ),
      ),
    );
  }
}
