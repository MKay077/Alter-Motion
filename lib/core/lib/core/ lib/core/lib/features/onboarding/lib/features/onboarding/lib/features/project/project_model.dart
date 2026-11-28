/// Versioned project descriptor. Timeline/layers/keyframes are added in later phases.
class AlterProject {
  static const int formatVersion = 1;

  final String id;
  final String name;
  final int width, height, fps;
  final int backgroundColor; // ARGB
  final DateTime createdAt, modifiedAt;

  const AlterProject({
    required this.id,
    required this.name,
    required this.width,
    required this.height,
    required this.fps,
    required this.backgroundColor,
    required this.createdAt,
    required this.modifiedAt,
  });

  String get orientation => width > height ? 'Landscape' : (width < height ? 'Portrait' : 'Square');

  AlterProject copyWith({String? name, int? width, int? height, int? fps, int? backgroundColor}) => AlterProject(
        id: id,
        name: name ?? this.name,
        width: width ?? this.width,
        height: height ?? this.height,
        fps: fps ?? this.fps,
        backgroundColor: backgroundColor ?? this.backgroundColor,
        createdAt: createdAt,
        modifiedAt: DateTime.now().toUtc(),
      );

  Map<String, dynamic> toJson() => {
        'formatVersion': formatVersion,
        'id': id,
        'name': name,
        'width': width,
        'height': height,
        'fps': fps,
        'backgroundColor': backgroundColor,
        'createdAt': createdAt.toIso8601String(),
        'modifiedAt': modifi
