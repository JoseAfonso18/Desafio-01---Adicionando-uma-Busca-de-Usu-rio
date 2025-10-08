import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/online_users_state.dart';
import 'search_field.dart';
import 'users_list.dart';

/// Tela principal do aplicativo
class HomeScreen extends ConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simulador de Status Online'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(onlineUsersNotifierProvider.notifier).refreshUsers();
            },
            tooltip: 'Atualizar lista',
          ),
        ],
      ),
      body: Column(
        children: [
          // Campo de busca
          const SearchField(),
          
          // Lista de usuários
          const Expanded(
            child: UsersList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(onlineUsersNotifierProvider.notifier).refreshUsers();
        },
        tooltip: 'Atualizar usuários',
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
