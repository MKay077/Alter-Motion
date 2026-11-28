import 'package:flutter/material.dart';
import '../../core/terms.dart';

/// Separate notice shown after Terms acceptance; also readable from Settings.
class DisclaimerScreen extends StatelessWidget {
  final VoidCallback? onContinue;
  const DisclaimerScreen({super.key, this.onContinue});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: onContinue == null ? AppBar(title: const Text(disclaimerTitle)) : null,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (onContinue != null) ...[
              const SizedBox(height: 24),
              Text(disclaimerTitle, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 20),
            ],
            Expanded(
              child: SingleChildScrollView(
                child: Text(disclaimerBody, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5)),
              ),
            ),
            if (onContinue != null)
              SizedBox(width: double.infinity, child: FilledButton(onPressed: onContinue, child: const Text('Continue'))),
          ]),
        ),
      ),
    );
  }
}
