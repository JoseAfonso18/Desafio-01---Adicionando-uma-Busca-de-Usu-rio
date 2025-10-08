import '../models/user.dart';

/// Repository responsável por gerenciar os dados dos usuários
/// Esta camada abstrai a origem dos dados (API, banco de dados, etc.)
class UserRepository {
  // Lista simulada de usuários (em um app real, isso viria de uma API ou banco)
  final List<User> _users = [
    User(id: '1', name: 'Alice', isOnline: true),
    User(id: '2', name: 'Bob', isOnline: false),
    User(id: '3', name: 'Charlie', isOnline: true),
    User(id: '4', name: 'Diana', isOnline: false),
    User(id: '5', name: 'Eve', isOnline: true),
    User(id: '6', name: 'Frank', isOnline: false),
    User(id: '7', name: 'Grace', isOnline: true),
    User(id: '8', name: 'Henry', isOnline: false),
  ];

  /// Retorna todos os usuários
  List<User> getAllUsers() {
    return List.unmodifiable(_users);
  }

  /// Busca usuários por nome (filtro case-insensitive)
  List<User> searchUsers(String searchTerm) {
    if (searchTerm.isEmpty) {
      return getAllUsers();
    }
    
    return _users
        .where((user) => 
            user.name.toLowerCase().contains(searchTerm.toLowerCase()))
        .toList();
  }

  /// Atualiza o status online de um usuário
  void toggleUserStatus(String userId) {
    final userIndex = _users.indexWhere((user) => user.id == userId);
    if (userIndex != -1) {
      _users[userIndex].isOnline = !_users[userIndex].isOnline;
    }
  }

  /// Retorna um usuário específico por ID
  User? getUserById(String userId) {
    try {
      return _users.firstWhere((user) => user.id == userId);
    } catch (e) {
      return null;
    }
  }
}
