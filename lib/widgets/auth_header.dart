import 'package:flutter/material.dart';
import '../constants.dart';

class AuthHeader extends StatelessWidget {
  final String title, subtitle;
  const AuthHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const CircleAvatar(
        radius: 38,
        backgroundColor: kPrimary,
        child: Icon(Icons.hotel, color: Colors.white, size: 40),
      ),
      const SizedBox(height: 16),
      Text(title,
          style: const TextStyle(
              fontSize: 28, fontWeight: FontWeight.bold, color: kPrimary)),
      const SizedBox(height: 6),
      Text(subtitle, style: TextStyle(color: Colors.grey.shade600)),
      const SizedBox(height: 28),
    ]);
  }
}
