/// Small value types shared by the store, the screens and the backend wrapper.
class PostConfig {
  PostConfig._();

  /// Must equal REGION in functions/index.js.
  static const region = 'europe-west1';
  static const minChars = 8;
  static const maxChars = 280;
  static const maxLines = 6;

  /// Used for the flight progress bar when the server did not tell when the letter left.
  static const fallbackFlightMinutes = 35;
}

/// A letter that reached me and is waiting to be read.
class PostInbox {
  const PostInbox({
    required this.id,
    required this.text,
    required this.lang,
    this.deliveredAt,
  });

  final String id;
  final String text;
  final String lang;
  final DateTime? deliveredAt;

  Map<String, dynamic> toJson() => {
    'id': id,
    'text': text,
    'lang': lang,
    'at': deliveredAt?.millisecondsSinceEpoch,
  };

  static PostInbox? fromJson(Object? j) {
    if (j is! Map) return null;
    final id = j['id'], text = j['text'];
    if (id is! String || text is! String) return null;
    final at = j['at'] ?? j['deliveredAtMs'];
    return PostInbox(
      id: id,
      text: text,
      lang: (j['lang'] as String?) ?? 'en',
      deliveredAt: at is num
          ? DateTime.fromMillisecondsSinceEpoch(at.toInt())
          : null,
    );
  }
}

/// The letter I sent today (state is driven by the server clock, mirrored locally).
class PostOutbox {
  const PostOutbox({
    required this.id,
    required this.status,
    this.returnAt,
    this.deliveredAt,
    this.readAt,
    this.sentAt,
  });

  final String id;

  /// flying | delivered | read | expired | removed
  final String status;
  final DateTime? returnAt;
  final DateTime? deliveredAt;
  final DateTime? readAt;

  /// When the letter left (local clock or server). Used for the real flight progress.
  final DateTime? sentAt;

  PostOutbox copyWith({DateTime? sentAt}) => PostOutbox(
    id: id,
    status: status,
    returnAt: returnAt,
    deliveredAt: deliveredAt,
    readAt: readAt,
    sentAt: sentAt ?? this.sentAt,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'status': status,
    'sent': sentAt?.millisecondsSinceEpoch,
    'ret': returnAt?.millisecondsSinceEpoch,
    'del': deliveredAt?.millisecondsSinceEpoch,
    'read': readAt?.millisecondsSinceEpoch,
  };

  static DateTime? _d(Object? v) =>
      v is num ? DateTime.fromMillisecondsSinceEpoch(v.toInt()) : null;

  static PostOutbox? fromJson(Object? j) {
    if (j is! Map) return null;
    final id = j['id'], status = j['status'];
    if (id is! String || status is! String) return null;
    return PostOutbox(
      id: id,
      status: status,
      returnAt: _d(j['ret'] ?? j['returnAtMs']),
      deliveredAt: _d(j['del'] ?? j['deliveredAtMs']),
      readAt: _d(j['read'] ?? j['readAtMs']),
      sentAt: _d(j['sent'] ?? j['sentAtMs'] ?? j['createdAtMs']),
    );
  }
}

/// Result of pressing "send".
class PostSendOutcome {
  const PostSendOutcome.ok(this.returnAt) : ok = true, code = null;
  const PostSendOutcome.fail(this.code) : ok = false, returnAt = null;

  final bool ok;

  /// empty · too_short · too_long · too_many_lines · profanity · phone · link · email · handle · contact · name · spam ·
  /// daily_limit · consent_required · blocked · network · unknown
  final String? code;
  final DateTime? returnAt;
}

class PostException implements Exception {
  const PostException(this.code);
  final String code;
  @override
  String toString() => 'PostException($code)';
}
