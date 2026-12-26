class CeliaMemoryFact {
  const CeliaMemoryFact({
    required this.id,
    required this.category,
    required this.fact,
    this.source = 'inferred',
    this.updatedAt,
  });

  final String id;
  final String category;
  final String fact;
  final String source;
  final DateTime? updatedAt;

  bool get isExplicit => source == 'explicit';

  factory CeliaMemoryFact.fromJson(Map<String, dynamic> json) {
    return CeliaMemoryFact(
      id: json['id']?.toString() ?? '',
      category: json['category']?.toString() ?? 'other',
      fact: json['fact']?.toString() ?? '',
      source: json['source']?.toString() ?? 'inferred',
      updatedAt: DateTime.tryParse(json['updatedAt']?.toString() ?? ''),
    );
  }
}

class CeliaMemoryEpisode {
  const CeliaMemoryEpisode({
    required this.id,
    required this.mode,
    required this.summary,
    this.openLoops = const [],
    this.updatedAt,
  });

  final String id;
  final String mode;
  final String summary;
  final List<String> openLoops;
  final DateTime? updatedAt;

  bool get fromAvatar => mode == 'avatar';

  factory CeliaMemoryEpisode.fromJson(Map<String, dynamic> json) {
    final loops = json['openLoops'];
    return CeliaMemoryEpisode(
      id: json['id']?.toString() ?? '',
      mode: json['mode']?.toString() ?? 'chat',
      summary: json['summary']?.toString() ?? '',
      openLoops: loops is List
          ? loops.map((item) => item.toString()).where((item) => item.isNotEmpty).toList()
          : const [],
      updatedAt: DateTime.tryParse(json['updatedAt']?.toString() ?? ''),
    );
  }
}

class CeliaMemorySnapshot {
  const CeliaMemorySnapshot({
    this.facts = const [],
    this.episodes = const [],
  });

  final List<CeliaMemoryFact> facts;
  final List<CeliaMemoryEpisode> episodes;

  bool get isEmpty => facts.isEmpty && episodes.isEmpty;

  factory CeliaMemorySnapshot.fromJson(Map<String, dynamic> json) {
    final facts = json['facts'];
    final episodes = json['episodes'];
    return CeliaMemorySnapshot(
      facts: facts is List
          ? facts
                .whereType<Map>()
                .map((item) => CeliaMemoryFact.fromJson(Map<String, dynamic>.from(item)))
                .toList()
          : const [],
      episodes: episodes is List
          ? episodes
                .whereType<Map>()
                .map(
                  (item) =>
                      CeliaMemoryEpisode.fromJson(Map<String, dynamic>.from(item)),
                )
                .toList()
          : const [],
    );
  }
}
