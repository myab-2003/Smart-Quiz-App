class Catogorey {
  final String id;
  final String name;
  final String description;
  final DateTime? createAt;

  Catogorey({
    required this.id,
    required this.name,
    required this.description,
    this.createAt,
  });

  factory Catogorey.fromJson(String id, Map<String, dynamic> json) {
    return Catogorey(
      id: id,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      createAt: json['createAt']?.toDate(), 
    );
  }

  Map<String, dynamic> tomap() {
    return {
      'name': name,
      'description': description,
      'createAt': createAt ?? DateTime.now(),
    };
  }

  Catogorey copyWith({String? name, String? description}) {
    return Catogorey(
      id: id,
      name: name ?? this.name,
      description: description ?? this.description,
      createAt: createAt,
    );
  }
}
