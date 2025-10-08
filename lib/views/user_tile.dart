import 'package:flutter/material.dart';
import '../models/user.dart';

/// Widget reutilizável para exibir cada usuário na lista
class UserTile extends StatelessWidget {
  final User user;
  final VoidCallback onTap;

  const UserTile({
    required this.user,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: user.isOnline ? Colors.green : Colors.grey,
          child: Text(
            user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          user.name,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Row(
          children: [
            Icon(
              user.isOnline ? Icons.circle : Icons.circle_outlined,
              size: 12,
              color: user.isOnline ? Colors.green : Colors.grey,
            ),
            const SizedBox(width: 4),
            Text(
              user.isOnline ? 'Online' : 'Offline',
              style: TextStyle(
                color: user.isOnline ? Colors.green : Colors.grey[600],
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        trailing: Icon(
          user.isOnline ? Icons.visibility : Icons.visibility_off,
          color: user.isOnline ? Colors.green : Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}
