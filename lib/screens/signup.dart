import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.local_parking, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 8),
            Text('Sign Up'),
          ],
        ),
      ),
      body: const Center(
        child: Text('Sign Up Screen', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
