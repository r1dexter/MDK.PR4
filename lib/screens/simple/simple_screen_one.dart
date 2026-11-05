import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../widgets/meditation_artwork.dart';

class SimpleScreenOne extends StatelessWidget {
  const SimpleScreenOne({super.key});

  static const _background = Color(0xFF079B9D);

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        leading: const BackButton(color: Colors.white),
        backgroundColor: _background,
        foregroundColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        title: const SizedBox.shrink(),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 12, 28, 18),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                children: [
                  const SizedBox(height: 32),
                  Text(
                    'medinow',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.4,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Meditate With Us!',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                  ),
                  const SizedBox(height: 28),
                  _LoginButton(
                    label: 'Sign in with Apple',
                    onPressed: () =>
                        _showMessage(context, 'Sign in with Apple'),
                  ),
                  const SizedBox(height: 10),
                  _LoginButton(
                    label: 'Continue with Email or Phone',
                    onPressed: () =>
                        _showMessage(context, 'Continue with Email or Phone'),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () =>
                        _showMessage(context, 'Continue with Google'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(42),
                    ),
                    child: const Text(
                      'Continue with Google',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 280,
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: const MeditationArtwork(
                        art: MeditationArt.sitting,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 106,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.black87,
                      borderRadius: BorderRadius.circular(4),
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
}

class _LoginButton extends StatelessWidget {
  const _LoginButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF20252A),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: Text(label),
      ),
    );
  }
}
