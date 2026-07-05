import 'package:flutter/material.dart';
import 'package:present_student/features/logic/present_provider/PresentProvider.dart';
import 'package:present_student/features/screens/students/attendance_page.dart';
import 'package:provider/provider.dart';

class Studentpage extends StatefulWidget {
  const Studentpage({super.key});

  @override
  State<Studentpage> createState() => _StudentpageState();
}

class _StudentpageState extends State<Studentpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.summarize),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AttendancePage()),
              );
            },
          ),
        ],
        backgroundColor: Color(0xFF2196F3),
        foregroundColor: Colors.white,
        title: Center(child: Text("All Students"),),
      ),
      body: Consumer<Presentprovider>(
        builder: (context, provider, child) {
          return ListView.separated(
            padding:  EdgeInsets.symmetric(vertical: 8),
            itemCount: provider.students.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final name = provider.students[index];
              final present = provider.isPresent(name);

              return Container(
                margin:  EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                padding:  EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                     CircleAvatar(
                      backgroundColor: Color(0xFFE3EAFD),
                      child: Icon(Icons.person, color: Colors.blue),
                    ),
                     SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        name,
                        style:  TextStyle(fontWeight: FontWeight.bold,fontSize: 20),
                      ),
                    ),
                    InkWell(
                      onTap: () => provider.setPresent(name),
                      child:  CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.green,
                        child: Icon(Icons.check, color: Colors.white, size: 18),
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () => provider.setAbsent(name),
                      child: const CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.red,
                        child: Icon(Icons.close, color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
