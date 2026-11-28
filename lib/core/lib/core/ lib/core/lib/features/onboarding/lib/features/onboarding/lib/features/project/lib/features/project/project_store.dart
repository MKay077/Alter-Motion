import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'project_model.dart';

/// One folder per project: project.json (+ project.json.bak from the previous save).
/// Saves are atomic (write temp, then rename) so a crash cannot corrupt a project.
class ProjectStore {
  final Directory root;
  ProjectStore(this.root);

  static Future<ProjectStore> open() async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory('${docs.path}/projects');
    await dir.create(recursive: true);
    return ProjectStore(dir);
  }

  File _file(String id) => File('${root.path}/$id/project.json');

  Future<void> save(AlterProject p) async {
    final f = _file(p.id);
    await f.parent.create(recursive: true);
    final tmp = File('${f.path}.tmp');
    await tmp.writeAsString(const JsonEncoder.withIndent('  ').convert(p.toJson()), flush: true);
    if (await f.exists()) await f.copy('${f.path}.bak');
    await tmp.rename(f.path);
  }

  Future<AlterProject> _read(File f) async =>
      AlterProject.fromJson(jsonDecode(await f.readAsString()) as Map<String, dynamic>);

  /// Loads a project, falling back to the backup if the main file is damaged.
  Future<AlterProject> load(String id) async {
    final f = _file(id);
    try {
      return await _read(f);
    } catch (_) {
      final bak = File('${f.path}.bak');
      if (await bak.exists()) return _read(bak);
      rethrow;
    }
  }

  /// Lists readable projects; unreadable ones are skipped, never deleted.
  Future<List<AlterProject>> list() async {
    final out = <AlterProject>[];
    if (!await root.exists()) return out;
    await for (final e in root.list()) {
      if (e is Directory) {
        try {
          out.add(await load(e.uri.pathSegments.where((s) => s.isNotEmpty).last));
        } catch (_) {}
      }
    }
    return out;
  }

  Future<void> delete(String id) async {
    final d = Directory('${root.path}/$id');
    if (await d.exists()) await d.delete(recursive: true);
  }
}
