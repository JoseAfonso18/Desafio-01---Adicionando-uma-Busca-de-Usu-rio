import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:simulador_status_online/models/user.dart';
import 'package:simulador_status_online/repositories/user_repository.dart';
import 'package:simulador_status_online/viewmodels/online_users_state.dart';

void main() {
  group('OnlineUsersNotifier', () {
    late UserRepository userRepository;
    late OnlineUsersNotifier notifier;
    late ProviderContainer container;

    setUp(() {
      userRepository = UserRepository();
      notifier = OnlineUsersNotifier(userRepository);
      container = ProviderContainer(
        overrides: [
          userRepositoryProvider.overrideWithValue(userRepository),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('deve inicializar com todos os usuários', () {
      expect(notifier.state.users.length, equals(8));
      expect(notifier.state.searchTerm, equals(''));
      expect(notifier.state.isLoading, equals(false));
    });

    test('deve alternar o status de um usuário', () {
      final initialStatus = notifier.state.users.first.isOnline;
      
      notifier.toggleUserStatus(notifier.state.users.first.id);
      
      expect(
        notifier.state.users.first.isOnline, 
        equals(!initialStatus),
      );
    });

    test('deve atualizar o termo de busca', () {
      const searchTerm = 'Alice';
      
      notifier.updateSearchTerm(searchTerm);
      
      expect(notifier.state.searchTerm, equals(searchTerm));
    });

    test('deve filtrar usuários corretamente', () {
      // Testa busca por nome completo
      notifier.updateSearchTerm('Alice');
      expect(notifier.state.filteredUsers.length, equals(1));
      expect(notifier.state.filteredUsers.first.name, equals('Alice'));

      // Testa busca por parte do nome
      notifier.updateSearchTerm('Char');
      expect(notifier.state.filteredUsers.length, equals(1));
      expect(notifier.state.filteredUsers.first.name, equals('Charlie'));

      // Testa busca case-insensitive
      notifier.updateSearchTerm('bob');
      expect(notifier.state.filteredUsers.length, equals(1));
      expect(notifier.state.filteredUsers.first.name, equals('Bob'));

      // Testa busca que não encontra nada
      notifier.updateSearchTerm('XYZ');
      expect(notifier.state.filteredUsers.length, equals(0));

      // Testa busca vazia
      notifier.updateSearchTerm('');
      expect(notifier.state.filteredUsers.length, equals(8));
    });

    test('deve recarregar usuários corretamente', () {
      // Modifica um usuário diretamente no repository
      userRepository.toggleUserStatus('1');
      
      // Recarrega através do notifier
      notifier.refreshUsers();
      
      // Verifica se o estado foi atualizado
      final alice = notifier.state.users.firstWhere((u) => u.id == '1');
      expect(alice.isOnline, equals(false)); // Alice estava online, agora deve estar offline
    });

    test('deve manter o termo de busca após recarregar usuários', () {
      notifier.updateSearchTerm('Alice');
      notifier.refreshUsers();
      
      expect(notifier.state.searchTerm, equals('Alice'));
      expect(notifier.state.filteredUsers.length, equals(1));
    });
  });

  group('OnlineUsersState', () {
    test('deve filtrar usuários corretamente no getter filteredUsers', () {
      final users = [
        User(id: '1', name: 'Alice', isOnline: true),
        User(id: '2', name: 'Bob', isOnline: false),
        User(id: '3', name: 'Charlie', isOnline: true),
      ];

      // Testa sem termo de busca
      var state = OnlineUsersState(users: users);
      expect(state.filteredUsers.length, equals(3));

      // Testa com termo de busca
      state = OnlineUsersState(users: users, searchTerm: 'Alice');
      expect(state.filteredUsers.length, equals(1));
      expect(state.filteredUsers.first.name, equals('Alice'));

      // Testa busca case-insensitive
      state = OnlineUsersState(users: users, searchTerm: 'bob');
      expect(state.filteredUsers.length, equals(1));
      expect(state.filteredUsers.first.name, equals('Bob'));

      // Testa busca que não encontra nada
      state = OnlineUsersState(users: users, searchTerm: 'XYZ');
      expect(state.filteredUsers.length, equals(0));
    });

    test('deve criar cópia do estado corretamente', () {
      final users = [User(id: '1', name: 'Alice', isOnline: true)];
      final originalState = OnlineUsersState(
        users: users,
        searchTerm: 'test',
        isLoading: true,
      );

      final newState = originalState.copyWith(
        searchTerm: 'new search',
        isLoading: false,
      );

      expect(newState.users, equals(users));
      expect(newState.searchTerm, equals('new search'));
      expect(newState.isLoading, equals(false));
    });

    test('deve comparar estados corretamente', () {
      final users1 = [User(id: '1', name: 'Alice', isOnline: true)];
      final users2 = [User(id: '1', name: 'Alice', isOnline: true)];
      final users3 = [User(id: '2', name: 'Bob', isOnline: false)];

      final state1 = OnlineUsersState(users: users1, searchTerm: 'test');
      final state2 = OnlineUsersState(users: users2, searchTerm: 'test');
      final state3 = OnlineUsersState(users: users3, searchTerm: 'test');

      expect(state1, equals(state2));
      expect(state1, isNot(equals(state3)));
    });
  });

  group('UserRepository', () {
    late UserRepository repository;

    setUp(() {
      repository = UserRepository();
    });

    test('deve retornar todos os usuários', () {
      final users = repository.getAllUsers();
      expect(users.length, equals(8));
    });

    test('deve buscar usuários por nome', () {
      var results = repository.searchUsers('Alice');
      expect(results.length, equals(1));
      expect(results.first.name, equals('Alice'));

      results = repository.searchUsers('a'); // Deve encontrar Alice, Diana, Grace, Henry, Frank
      expect(results.length, equals(5));

      results = repository.searchUsers('XYZ');
      expect(results.length, equals(0));

      results = repository.searchUsers('');
      expect(results.length, equals(8));
    });

    test('deve alternar status de usuário', () {
      final user = repository.getUserById('1');
      expect(user, isNotNull);
      final initialStatus = user!.isOnline;

      repository.toggleUserStatus('1');
      final updatedUser = repository.getUserById('1');
      expect(updatedUser!.isOnline, equals(!initialStatus));
    });

    test('deve retornar usuário por ID', () {
      final user = repository.getUserById('1');
      expect(user, isNotNull);
      expect(user!.name, equals('Alice'));

      final nonExistentUser = repository.getUserById('999');
      expect(nonExistentUser, isNull);
    });
  });
}
