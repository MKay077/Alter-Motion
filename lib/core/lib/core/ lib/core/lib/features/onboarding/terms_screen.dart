import 'package:flutter/material.dart';
import '../../core/terms.dart';

/// Full Terms of Service. In [readOnly] mode (Settings) there is no acceptance UI.
class TermsScreen extends StatefulWidget {
  final bool readOnly;
  final Future<void> Function()? onAccepted;
  const TermsScreen({super.key, this.readOnly = false, this.onAccepted});

  @override
  State<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> {
  bool _checked = false;
  bool _busy = false;

  Future<void> _accept() async {
    setState(() => _busy = true);
    await widget.onAccepted?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Terms of Service')),
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: Scrollbar(
              child: ListView(padding: const EdgeInsets.all(20), children: [
                Text('Version $termsVersion', style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 16),
                for (final s in termsSections) ...[
                  Text(s.heading, style: Theme.of(context).textTheme.titleMedium),
                  const Siz
