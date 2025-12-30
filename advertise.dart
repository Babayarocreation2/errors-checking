import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:tahzibul_adfal_school_kano/services/api_service.dart';

class AdvertiseScreen extends StatefulWidget {
  final ApiService apiService;
  const AdvertiseScreen({super.key, required this.apiService});

  @override
  State<AdvertiseScreen> createState() => _AdvertiseScreenState();
}

class _AdvertiseScreenState extends State<AdvertiseScreen> {
  late Future<List<dynamic>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.apiService.getBrandings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<dynamic>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return const Center(child: Text('Error loading advertise data'));
          }
          final items = snap.data ?? [];
          final branding = items.isNotEmpty ? items.first as Map<String, dynamic> : {};

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top buttons
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/apply'),
                        child: const Text('Apply'),
                      ),
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/login'),
                        child: const Text('Login'),
                      ),
                      ElevatedButton(
                        onPressed: () => _showKycStub(context),
                        child: const Text('KYC'),
                      ),
                    ],
                  ),
                ),
                // School Info
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        branding['school_name'] ?? 'Tahzibul Adfal School',
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Address: ${branding['address'] ?? 'Kano, Nigeria'}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Motto: ${branding['motto'] ?? 'Knowledge and Piety'}',
                        style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Phone: ${branding['phone_number'] ?? '08158881499'}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 16),
                      if (branding['advertising_text'] != null)
                        Text(
                          branding['advertising_text'],
                          style: const TextStyle(fontSize: 16),
                        ),
                      const SizedBox(height: 16),
                      if (branding['news'] != null)
                        Text(
                          'News: ${branding['news']}',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      const SizedBox(height: 16),
                      if (branding['vision'] != null)
                        Text(
                          'Vision: ${branding['vision']}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      const SizedBox(height: 16),
                      if (branding['mission'] != null)
                        Text(
                          'Mission: ${branding['mission']}',
                          style: const TextStyle(fontSize: 16),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Photos Carousel
                if ((branding['photos'] as List<dynamic>?)?.isNotEmpty ?? false)
                  CarouselSlider(
                    options: CarouselOptions(
                      height: 200,
                      autoPlay: true,
                      enlargeCenterPage: true,
                    ),
                    items: (branding['photos'] as List<dynamic>).map<Widget>((photo) {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        margin: const EdgeInsets.symmetric(horizontal: 5.0),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.network(
                          photo as String,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Center(child: Text('Image not available')),
                        ),
                      );
                    }).toList(),
                  )
                else
                  Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: const Center(child: Text('No photos available')),
                  ),
                const SizedBox(height: 20),
                // Bottom buttons
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/apply'),
                        child: const Text('Apply'),
                      ),
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/login'),
                        child: const Text('Login'),
                      ),
                      ElevatedButton(
                        onPressed: () => _showKycStub(context),
                        child: const Text('KYC'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/home'),
                    child: const Text('Skip to Home'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showKycStub(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('KYC / Face ID'),
        content: const Text('KYC / Face ID will be implemented. For now please ask admin to register face data.'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ),
    );
  }
}
