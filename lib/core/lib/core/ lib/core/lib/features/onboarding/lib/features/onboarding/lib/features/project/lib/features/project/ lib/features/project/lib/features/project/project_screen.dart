import 'package:flutter/material.dart';
import 'project_model.dart';
import 'project_store.dart';

/// Project details. The timeline editor arrives in Phase 2.
class ProjectScreen extends StatefulWidget {
  final ProjectStore store;
  final AlterProject project;
  const ProjectScreen({super.key, required this.store, required this.project});
  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> {
  late AlterProject _p = widget.project;
  late final _name = TextEditingController(text: _p.name);

  Future<void> _rename() async {
    final n = _name.text.trim();
    if (n.isEmpty || n == _p.name) return;
    _p = _p.copyWith(name: n);
    await widget.store.save(_p);
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved')));
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Delete project?'),
        content: Text('"${_p.name}" will be permanently deleted from this device.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Delete')),
        ],
      ),
    );
    if (ok == true) {
      await widget.store.delete(_p.id);
      if (mounted) Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Project'), actions: [
          IconButton(icon: const Icon(Icons.delete_outline), onPressed: _delete),
        ]),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          TextField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'Name'),
            onEditingComplete: _rename,
            onTapOutside: (_) => _rename(),
          ),
          const SizedBox(height: 20),
          Text('${_p.width} × ${_p.height}  •  ${_p.fps} fps  •  ${_p.orientation}'),
          const SizedBox(height: 8),
          Text('Last edited ${_p.modifiedAt.toLocal()}'),
          const SizedBox(height: 24),
          const Text('The timeline editor is planned for Phase 2.'),
        ]),
      );
}
