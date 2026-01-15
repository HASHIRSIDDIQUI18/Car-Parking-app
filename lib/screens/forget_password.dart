import 'package:flutter/material.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.local_parking, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 8),
            Text('Forgot Password'),
          ],
        ),
      ),
      body: const Center(
        child: Text('Forgot Password Screen', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
