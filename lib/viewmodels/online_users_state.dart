import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user.dart';
import '../repositories/user_repository.dart';

/// Estado que representa a lista de usuários e o termo de busca
class OnlineUsersState {
  final List<User> users;
  final String searchTerm;
  final bool isLoading;

  const OnlineUsersState({
    required this.users,
    this.searchTerm = '',
    this.isLoading = false,
  });

  /// Retorna os usuários filtrados baseado no termo de busca
  List<User> get filteredUsers {
    if (searchTerm.isEmpty) {
      return users;
    }
    
    return users
        .where((user) => 
            user.name.toLowerCase().contains(searchTerm.toLowerCase()))
        .toList();
  }

  /// Cria uma cópia do estado com os campos modificados
  OnlineUsersState copyWith({
    List<User>? users,
    String? searchTerm,
    bool? isLoading,
  }) {
    return OnlineUsersState(
      users: users ?? this.users,
      searchTerm: searchTerm ?? this.searchTerm,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is OnlineUsersState &&
        _listEquals(other.users, users) &&
        other.searchTerm == searchTerm &&
        other.isLoading == isLoading;
  }

  @override
  int get hashCode {
    return Object.hash(
      Object.hashAll(users),
      searchTerm,
      isLoading,
    );
  }

  /// Helper method to compare lists
  bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// StateNotifier responsável por gerenciar o estado dos usuários online
class OnlineUsersNotifier extends StateNotifier<OnlineUsersState> {
  final UserRepository _userRepository;

  OnlineUsersNotifier(this._userRepository) : super(
    OnlineUsersState(users: _userRepository.getAllUsers()),
  );

  /// Atualiza o termo de busca e filtra os usuários
  void updateSearchTerm(String searchTerm) {
    state = state.copyWith(searchTerm: searchTerm);
  }

  /// Alterna o status online de um usuário
  void toggleUserStatus(String userId) {
    _userRepository.toggleUserStatus(userId);
    
    // Atualiza a lista de usuários no estado
    final updatedUsers = _userRepository.getAllUsers();
    state = state.copyWith(users: updatedUsers);
  }

  /// Recarrega todos os usuários do repository
  void refreshUsers() {
    final users = _userRepository.getAllUsers();
    state = state.copyWith(users: users);
  }

  /// Busca usuários no repository
  void searchUsers(String searchTerm) {
    state = state.copyWith(isLoading: true);
    
    // Simula uma busca assíncrona (em um app real, isso seria uma chamada de API)
    Future.delayed(const Duration(milliseconds: 300), () {
      final users = _userRepository.searchUsers(searchTerm);
      state = state.copyWith(
        users: users,
        searchTerm: searchTerm,
        isLoading: false,
      );
    });
  }
}

/// Provider para o UserRepository
final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository();
});

/// Provider para o OnlineUsersNotifier
final onlineUsersNotifierProvider = StateNotifierProvider<OnlineUsersNotifier, OnlineUsersState>(
  (ref) {
    final userRepository = ref.watch(userRepositoryProvider);
    return OnlineUsersNotifier(userRepository);
  },
);

/// Provider para os usuários filtrados (computed)
final filteredUsersProvider = Provider<List<User>>((ref) {
  final state = ref.watch(onlineUsersNotifierProvider);
  return state.filteredUsers;
});

/// Provider para o termo de busca atual
final searchTermProvider = Provider<String>((ref) {
  final state = ref.watch(onlineUsersNotifierProvider);
  return state.searchTerm;
});
