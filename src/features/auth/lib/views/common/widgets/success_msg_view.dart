import 'package:flutter/material.dart';

class SuccessMsgView extends StatelessWidget {
  final String title;

  const SuccessMsgView({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(title),
      ),
    );
  }
}
