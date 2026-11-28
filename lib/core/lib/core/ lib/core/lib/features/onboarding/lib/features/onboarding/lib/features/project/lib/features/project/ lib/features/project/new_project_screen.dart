import 'package:flutter/material.dart';
import 'project_model.dart';
import 'project_store.dart';

class NewProjectScreen extends StatefulWidget {
  final ProjectStore store;
  const NewProjectScreen({super.key, required this.store});
  @override
  State<NewProjectScreen> createState() => _NewProjectScreenState();
}

class _NewProjectScreenState extends State<NewProjectScreen> {
  final _name = TextEditingController(text: 'Untitled Project');
  String _ratio = '16:9';
  int _short = 1080; // length of the shorter side
  int _fps = 30;
  int _bg = 0xFF000000;

  static const _ratios = {'16:9': [16, 9], '9:16': [9, 16], '1:1': [1, 1], '4:5': [4, 5]};
  static const _bgs = [0xFF000000, 0xFFFFFFFF, 0xFF101116, 0xFF8175F5];

  (int, int) get _size {
    final r = _ratios[_ratio]!;
    final w = r[0], h = r[1];
    final scale = _short / (w < h ? w : h);
    int even(double v) => (v.round() ~/ 2) * 2; // video codecs need even sizes
    return (even(w * scale), even(h * scale));
  }

  Future<void> _create() async {
    final name = _name.text.trim();
    if (name.isEmpty) return;
    final (w, h) = _size;
    final now = DateTime.now().toUtc();
    final p = AlterProject(
      id: now.microsecondsSinceEpoch.toString(),
      name: name, width: w, height
