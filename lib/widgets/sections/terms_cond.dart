import 'package:flutter/material.dart';

class TermsAndConditions extends StatelessWidget {
  const TermsAndConditions({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16.0),
      child: TextField(
        decoration: InputDecoration(
          labelText: 'Terms & Conditions',
          border: OutlineInputBorder(),
        ),
        maxLines: 3,
      ),
    );
  }
}