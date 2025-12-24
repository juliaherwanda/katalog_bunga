class Flower {
  final int? id;
  final String name;
  final String scientificName;
  final String description;
  final String imageUrl;
  final String category;
  final String origin;
  final String careLevel;
  bool isFavorite;

  Flower({
    this.id,
    required this.name,
    required this.scientificName,
    required this.description,
    required this.imageUrl,
    required this.category,
    required this.origin,
    required this.careLevel,
    this.isFavorite = false,
  });

  // From JSON (API)
  factory Flower.fromJson(Map<String, dynamic> json) {
    return Flower(
      id: json['id'],
      name: json['name'] ?? '',
      scientificName: json['scientific_name'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? '',
      category: json['category'] ?? '',
      origin: json['origin'] ?? '',
      careLevel: json['care_level'] ?? 'Medium',
      isFavorite: json['is_favorite'] == 1,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'scientific_name': scientificName,
      'description': description,
      'image_url': imageUrl,
      'category': category,
      'origin': origin,
      'care_level': careLevel,
      'is_favorite': isFavorite ? 1 : 0,
    };
  }

  // From Database
  factory Flower.fromDatabase(Map<String, dynamic> map) {
    return Flower(
      id: map['id'],
      name: map['name'],
      scientificName: map['scientific_name'],
      description: map['description'],
      imageUrl: map['image_url'],
      category: map['category'],
      origin: map['origin'],
      careLevel: map['care_level'],
      isFavorite: map['is_favorite'] == 1,
    );
  }

  // To Database
  Map<String, dynamic> toDatabase() {
    return {
      'id': id,
      'name': name,
      'scientific_name': scientificName,
      'description': description,
      'image_url': imageUrl,
      'category': category,
      'origin': origin,
      'care_level': careLevel,
      'is_favorite': isFavorite ? 1 : 0,
    };
  }

  Flower copyWith({
    int? id,
    String? name,
    String? scientificName,
    String? description,
    String? imageUrl,
    String? category,
    String? origin,
    String? careLevel,
    bool? isFavorite,
  }) {
    return Flower(
      id: id ?? this.id,
      name: name ?? this.name,
      scientificName: scientificName ?? this.scientificName,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      origin: origin ?? this.origin,
      careLevel: careLevel ?? this.careLevel,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}