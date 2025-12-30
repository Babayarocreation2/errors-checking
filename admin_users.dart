import 'package:flutter/material.dart';
import 'package:tahzibul_adfal_school_kano/services/api_service.dart';

class AdminUsers extends StatefulWidget {
  final ApiService apiService;
  const AdminUsers({super.key, required this.apiService});

  @override
  State<AdminUsers> createState() => _AdminUsersState();
}

class _AdminUsersState extends State<AdminUsers> {
  late Future<List<dynamic>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.apiService.getUsers();
  }

  Future<void> _refresh() async {
    setState(() => _future = widget.apiService.getUsers());
  }

  void _openCreate() async {
    final res = await Navigator.push(context, MaterialPageRoute(builder: (_) => CreateUserScreen(api: widget.apiService)));
    if (res == true) _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Users'), actions: [IconButton(onPressed: _openCreate, icon: const Icon(Icons.add))]),
      body: FutureBuilder<List<dynamic>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final users = snap.data ?? [];
          if (users.isEmpty) return const Center(child: Text('No users'));
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, i) {
                final u = users[i] as Map<String, dynamic>;
                return ListTile(
                  title: Text(u['full_name'] ?? u['username'] ?? ''),
                  subtitle: Text('${u['role'] ?? ''} • ${u['email'] ?? ''}'),
                  trailing: PopupMenuButton<String>(
                    onSelected: (action) async {
                      try {
                        if (action == 'reset') {
                          final res = await widget.api.resetUserPassword(u['id'] as int);
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['msg'] ?? 'Password reset')));
                        } else if (action == 'deactivate') {
                          await widget.api.updateUser(u['id'] as int, {'is_active': false});
                          _refresh();
                        } else if (action == 'activate') {
                          await widget.api.updateUser(u['id'] as int, {'is_active': true});
                          _refresh();
                        } else if (action == 'promote') {
                          await widget.api.updateUser(u['id'] as int, {'role': 'Admin'});
                          _refresh();
                        } else if (action == 'demote') {
                          await widget.api.updateUser(u['id'] as int, {'role': 'Student'});
                          _refresh();
                        }
                      } catch (e) {
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Action failed: $e')));
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(value: 'reset', child: Text('Reset password')),
                      if (u['is_active'] == true)
                        const PopupMenuItem(value: 'deactivate', child: Text('Deactivate'))
                      else
                        const PopupMenuItem(value: 'activate', child: Text('Activate')),
                      const PopupMenuDivider(),
                      const PopupMenuItem(value: 'promote', child: Text('Promote to Admin')),
                      const PopupMenuItem(value: 'demote', child: Text('Demote to Student')),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class CreateUserScreen extends StatefulWidget {
  final ApiService api;
  const CreateUserScreen({super.key, required this.api});

  @override
  State<CreateUserScreen> createState() => _CreateUserScreenState();
}

class _CreateUserScreenState extends State<CreateUserScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _full = TextEditingController();
  final _username = TextEditingController();
  final _password = TextEditingController();
  String _role = 'Student';
  bool _loading = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final payload = {
        'username': _username.text.trim(),
        'email': _email.text.trim(),
        'password': _password.text,
        'full_name': _full.text.trim(),
        'role': _role,
      };
      await widget.api.createUser(payload);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Create failed: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _email.dispose();
    _full.dispose();
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create User')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(controller: _username, decoration: const InputDecoration(labelText: 'Username'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            const SizedBox(height: 8),
            TextFormField(controller: _full, decoration: const InputDecoration(labelText: 'Full name'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            const SizedBox(height: 8),
            TextFormField(controller: _email, decoration: const InputDecoration(labelText: 'Email'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            const SizedBox(height: 8),
            TextFormField(controller: _password, decoration: const InputDecoration(labelText: 'Temporary password'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(value: _role, items: const [
              DropdownMenuItem(value: 'Admin', child: Text('Admin')),
              DropdownMenuItem(value: 'Principal', child: Text('Principal')),
              DropdownMenuItem(value: 'Student', child: Text('Student')),
              DropdownMenuItem(value: 'Parent', child: Text('Parent')),
              DropdownMenuItem(value: 'Teacher', child: Text('Teacher')),
            ], onChanged: (v) => setState(() => _role = v ?? 'Student'), decoration: const InputDecoration(labelText: 'Role')),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _loading ? null : _submit, child: _loading ? const CircularProgressIndicator() : const Text('Create')),
          ]),
        ),
      ),
    );
  }
}
