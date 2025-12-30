import 'package:flutter/material.dart';
import 'package:tahzibul_adfal_school_kano/services/api_service.dart';

class HomeScreen extends StatefulWidget {
  final ApiService apiService;
  const HomeScreen({super.key, required this.apiService});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _error;

  @override
  void initState() {
    super.initState();
    _redirectToDashboard();
  }

  Future<void> _redirectToDashboard() async {
    try {
      final role = await widget.apiService.getCurrentUserRole();
      if (!mounted) return;
      String route;
      switch (role) {
        case 'Admin':
        case 'Principal':
          route = '/dashboard/admin';
          break;
        case 'Teacher':
          route = '/dashboard/teacher';
          break;
        case 'Student':
          route = '/dashboard/student';
          break;
        case 'Parent':
          route = '/dashboard/parent';
          break;
        default:
          // If role is null or unknown, treat as not authenticated
          route = '/login';
          break;
      }
      Navigator.pushReplacementNamed(context, route);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Failed to authenticate. Please login again.');
      // Navigate to login after a delay
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) Navigator.pushReplacementNamed(context, '/login');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, size: 50, color: Colors.red),
              const SizedBox(height: 16),
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              const CircularProgressIndicator(),
            ],
          ),
        ),
      );
    }
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
