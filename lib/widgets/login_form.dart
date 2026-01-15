import 'package:flutter/material.dart';
class LogInForm extends StatefulWidget {
  const LogInForm({super.key});

  @override
  State<LogInForm> createState() => _LogInFormState();
}

class _LogInFormState extends State<LogInForm> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        buildInputForm('Email', false),
        buildInputForm('Password', true),
      ],
    );
  }

  Padding buildInputForm(String label, bool pass) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: TextFormField(
        obscureText: pass,
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: pass ? IconButton(
            onPressed: () {},
            icon: const Icon(Icons.visibility_off),
          ) : null),
      ),
    );
  }
}
