import 'package:flutter/material.dart';
import 'package:tahzibul_adfal_school_kano/services/api_service.dart';

class AdminApplications extends StatefulWidget {
  final ApiService apiService;
  const AdminApplications({super.key, required this.apiService});

  @override
  State<AdminApplications> createState() => _AdminApplicationsState();
}

class _AdminApplicationsState extends State<AdminApplications> {
  late Future<List<dynamic>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.apiService.getApplications();
  }

  Future<void> _approve(int id) async {
    try {
      final resp = await widget.apiService.approveApplication(id);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Approved: ${resp['username'] ?? ''}')));
      setState(() => _future = widget.apiService.getApplications());
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Approve failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Applications')),
      body: FutureBuilder<List<dynamic>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final apps = snap.data ?? [];
          if (apps.isEmpty) return const Center(child: Text('No applications'));
          return ListView.builder(
            itemCount: apps.length,
            itemBuilder: (context, i) {
              final a = apps[i] as Map<String, dynamic>;
              return ListTile(
                title: Text('${a['first_name'] ?? ''} ${a['last_name'] ?? ''}'),
                subtitle: Text('${a['section_need'] ?? ''} • ${a['email'] ?? ''}'),
                trailing: ElevatedButton(onPressed: () => _approve(a['id']), child: const Text('Approve')),
              );
            },
          );
        },
      ),
    );
  }
}
