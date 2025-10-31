class Conversation {
  final String id;
  final String dossierId;
  final List<String> participants;

  Conversation({
    required this.id,
    required this.dossierId,
    required this.participants,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      id: json['id'] ?? '',
      dossierId: json['dossierId'] ?? '',
      participants: List<String>.from(json['participants'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'dossierId': dossierId,
      'participants': participants,
    };
  }
}

class Message {
  final String id;
  final String contenu;
  final DateTime dateEnvoi;
  final String expediteurId;
  final String destinataireId;
  final bool statutLu;

  Message({
    required this.id,
    required this.contenu,
    required this.dateEnvoi,
    required this.expediteurId,
    required this.destinataireId,
    required this.statutLu,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'] ?? '',
      contenu: json['contenu'] ?? '',
      dateEnvoi: DateTime.parse(json['dateEnvoi'] ?? DateTime.now().toIso8601String()),
      expediteurId: json['expediteurId'] ?? '',
      destinataireId: json['destinataireId'] ?? '',
      statutLu: json['statutLu'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'contenu': contenu,
      'dateEnvoi': dateEnvoi.toIso8601String(),
      'expediteurId': expediteurId,
      'destinataireId': destinataireId,
      'statutLu': statutLu,
    };
  }
}
