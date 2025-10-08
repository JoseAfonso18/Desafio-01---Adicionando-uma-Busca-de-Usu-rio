/// Modelo de dados para representar um usuário no sistema
class User {
  final String id;
  final String name;
  bool isOnline;

  User({
    required this.id,
    required this.name,
    this.isOnline = false,
  });

  /// Cria uma cópia do usuário com os campos modificados
  User copyWith({
    String? id,
    String? name,
    bool? isOnline,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      isOnline: isOnline ?? this.isOnline,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.id == id &&
        other.name == name &&
        other.isOnline == isOnline;
  }

  @override
  int get hashCode {
    return id.hashCode ^ name.hashCode ^ isOnline.hashCode;
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, isOnline: $isOnline)';
  }
}
