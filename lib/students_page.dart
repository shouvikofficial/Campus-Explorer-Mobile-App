import 'package:flutter/material.dart';
import 'app_drawer.dart';

class StudentsPage extends StatelessWidget {
  const StudentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final students = List.generate(
      10,
      (i) => {
        "name": "Student ${i + 1}",
        "dept": "CSE Department",
      },
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Students')),
      drawer: const AppDrawer(),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: students.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFEDF2F7),
                radius: 24,
                child: Icon(Icons.person, color: Color(0xFF4A5568)),
              ),
              title: Text(
                students[index]["name"]!,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: Color(0xFF2D3748),
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  students[index]["dept"]!,
                  style: const TextStyle(
                    color: Color(0xFF718096),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios, 
                size: 14, 
                color: Color(0xFFA0AEC0),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            ),
          );
        },
      ),
    );
  }
}