class NotificationModel {
  final String id;
  final String type;
  final String contenu;
  final DateTime date;
  final String destinataireId;
  final bool statutLu;

  NotificationModel({
    required this.id,
    required this.type,
    required this.contenu,
    required this.date,
    required this.destinataireId,
    required this.statutLu,
  });

  // Conversion depuis JSON
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] ?? '',
      type: json['type'] ?? '',
      contenu: json['contenu'] ?? '',
      date: json['date'] != null 
          ? DateTime.parse(json['date'])
          : DateTime.now(),
      destinataireId: json['destinataire_id'] ?? json['destinataireId'] ?? '',
      statutLu: json['statut_lu'] ?? json['statutLu'] ?? false,
    );
  }

  // Conversion vers JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'contenu': contenu,
      'date': date.toIso8601String(),
      'destinataire_id': destinataireId,
      'statut_lu': statutLu,
    };
  }

  // Copie avec modifications
  NotificationModel copyWith({
    String? id,
    String? type,
    String? contenu,
    DateTime? date,
    String? destinataireId,
    bool? statutLu,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      type: type ?? this.type,
      contenu: contenu ?? this.contenu,
      date: date ?? this.date,
      destinataireId: destinataireId ?? this.destinataireId,
      statutLu: statutLu ?? this.statutLu,
    );
  }

  @override
  String toString() {
    return 'NotificationModel(id: $id, type: $type, contenu: $contenu, date: $date, statutLu: $statutLu)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NotificationModel && other.id == id;
  }

  @override
  int get hashCode {
    return id.hashCode;
  }
}