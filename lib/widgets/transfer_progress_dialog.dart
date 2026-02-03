import 'package:flutter/material.dart';

class TransferProgressDialog extends StatelessWidget {
  final String status;
  const TransferProgressDialog({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CircularProgressIndicator(),
        const SizedBox(height: 16),
        Text(status),
      ],
    );
  }
}
