class RadioModel {
  final int id;
  final String name;
  final String url;
  final String img;

  /// Extra stream URLs tried (in order) when [url] fails to open.
  final List<String> fallbackUrls;

  const RadioModel({
    required this.id,
    required this.name,
    required this.url,
    required this.img,
    this.fallbackUrls = const [],
  });

  /// Stable identity of a station. [id] is re-numbered whenever the list is rebuilt
  /// (local list + remote refresh), so favourites / history / selection use the URL.
  String get key => url.trim();

  /// Primary URL followed by the fallbacks, without blanks or duplicates.
  List<String> get allUrls {
    final out = <String>[];
    for (final u in [url, ...fallbackUrls]) {
      final t = u.trim();
      if (t.isNotEmpty && !out.contains(t)) out.add(t);
    }
    return out;
  }

  RadioModel copyWith({
    int? id,
    String? name,
    String? url,
    String? img,
    List<String>? fallbackUrls,
  }) =>
      RadioModel(
        id: id ?? this.id,
        name: name ?? this.name,
        url: url ?? this.url,
        img: img ?? this.img,
        fallbackUrls: fallbackUrls ?? this.fallbackUrls,
      );

  factory RadioModel.fromJson(Map<String, dynamic> json) {
    final alt = json['alt'];
    return RadioModel(
      id: _asInt(json['id']),
      name: '${json['name'] ?? ''}'.trim(),
      url: '${json['url'] ?? ''}'.trim(),
      img: '${json['img'] ?? ''}'.trim(),
      fallbackUrls: alt is List
          ? alt.map((e) => '$e'.trim()).where((e) => e.isNotEmpty).toList()
          : const [],
    );
  }

  static int _asInt(Object? v) {
    if (v is int) return v;
    if (v is num) return v.toInt();
    return int.tryParse('$v') ?? 0;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'url': url,
      'img': img,
      if (fallbackUrls.isNotEmpty) 'alt': fallbackUrls,
    };
  }

  @override
  bool operator ==(Object other) => other is RadioModel && other.key == key;

  @override
  int get hashCode => key.hashCode;
}
