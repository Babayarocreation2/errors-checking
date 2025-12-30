
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/exam_result_analytics.dart';
import 'forms/exam_result_analytics_form.dart';

class ExamResultAnalyticsScreen extends StatefulWidget {
  @override
  _ExamResultAnalyticsScreenState createState() => _ExamResultAnalyticsScreenState();
}

class _ExamResultAnalyticsScreenState extends State<ExamResultAnalyticsScreen> {
  List<ExamResultAnalytics> items = [];

  @override
  void initState() {
    super.initState();
    fetchItems();
  }

  Future<void> fetchItems() async {
    final response = await http.get(Uri.parse('http://localhost:8000/exam_result_analyticss'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      setState(() {
        items = data.map((json) => ExamResultAnalytics.fromJson(json)).toList();
      });
    }
  }

  Future<void> deleteItem(int id) async {
    final response = await http.delete(Uri.parse('http://localhost:8000/exam_result_analyticss/$id'));
    if (response.statusCode == 200) {
      fetchItems();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ExamResultAnalytics'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            margin: EdgeInsets.all(8.0),
            child: ListTile(
              title: Text('Item ${item.id}'),
              subtitle: Text(''),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () => deleteItem(item.id),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ExamResultAnalyticsForm()),
          );
          if (result == true) {
            fetchItems();
          }
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
