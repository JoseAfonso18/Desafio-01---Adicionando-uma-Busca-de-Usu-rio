import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/online_users_state.dart';

/// Widget para o campo de busca de usuários
class SearchField extends ConsumerStatefulWidget {
  const SearchField({Key? key}) : super(key: key);

  @override
  ConsumerState<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends ConsumerState<SearchField> {
  late TextEditingController _controller;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    // Cancela o timer anterior se existir
    _debounceTimer?.cancel();
    
    // Cria um novo timer para debounce (evita muitas chamadas durante a digitação)
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      ref.read(onlineUsersNotifierProvider.notifier).searchUsers(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final searchTerm = ref.watch(searchTermProvider);
    final isLoading = ref.watch(onlineUsersNotifierProvider).isLoading;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Buscar Usuários',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _controller,
            onChanged: _onSearchChanged,
            decoration: InputDecoration(
              hintText: 'Digite o nome do usuário...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: searchTerm.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _controller.clear();
                        ref.read(onlineUsersNotifierProvider.notifier)
                            .updateSearchTerm('');
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.grey[100],
            ),
          ),
          if (isLoading) ...[
            const SizedBox(height: 8),
            const Row(
              children: [
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                SizedBox(width: 8),
                Text('Buscando...'),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

