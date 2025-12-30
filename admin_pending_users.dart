import 'package:flutter/material.dart';
import 'package:tahzibul_adfal_school_kano/services/api_service.dart';

class AdminPendingUsers extends StatefulWidget {
  final ApiService apiService;
  const AdminPendingUsers({super.key, required this.apiService});

  @override
  State<AdminPendingUsers> createState() => _AdminPendingUsersState();
}

class _AdminPendingUsersState extends State<AdminPendingUsers> {
  late Future<List<dynamic>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.apiService.getPendingUsers();
  }

  Future<void> _approve(String username) async {
    try {
      await widget.apiService.approveUser(username);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('User approved')));
      setState(() {
        _future = widget.apiService.getPendingUsers();
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Approve failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pending Users')),
      body: FutureBuilder<List<dynamic>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final users = snap.data ?? [];
          if (users.isEmpty) return const Center(child: Text('No pending users'));
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, i) {
              final u = users[i] as Map<String, dynamic>;
              return ListTile(
                title: Text(u['username'] ?? ''),
                subtitle: Text(u['email'] ?? ''),
                trailing: ElevatedButton(onPressed: () => _approve(u['username']), child: const Text('Approve')),
              );
            },
          );
        },
      ),
    );
  }
}
