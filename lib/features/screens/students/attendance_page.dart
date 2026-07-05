import 'package:flutter/material.dart';
import 'package:present_student/features/logic/present_provider/PresentProvider.dart';
import 'package:provider/provider.dart';

class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<Presentprovider>();

    List<String> present = [];
    List<String> absent = [];

    for (var name in provider.students) {
      if (provider.isPresent(name)) {
        present.add(name);
      } else {
        absent.add(name);
      }
    }

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor:  Color(0xFF2196F3),
        foregroundColor: Colors.white,
        title: Center(child: Text("Attendance Summary"), ),
      ),
      body: ListView(
        padding:  EdgeInsets.all(12),
        children: [
          Container(
            padding:  EdgeInsets.all(12),
            decoration: BoxDecoration(
              color:  Color(0xFFEAF7EE),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Present Students (${present.length})",
                  style:  TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 20),
                ),
                 SizedBox(height: 8),
                for (var name in present)
                  Container(
                    margin:  EdgeInsets.only(bottom: 6),
                    padding:  EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                         Icon(Icons.person, color: Colors.green, size: 23),
                         SizedBox(width: 8),
                        Text(name,style: TextStyle(fontSize: 20),),                      ],
                    ),
                  ),
              ],
            ),
          ),
           SizedBox(height: 16),
          Container(
            padding:  EdgeInsets.all(12),
            decoration: BoxDecoration(
              color:  Color(0xFFFCEBEB),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Absent Students (${absent.length})",
                  style:  TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 20),
                ),
                 SizedBox(height: 8),
                for (var name in absent)
                  Container(
                    margin:  EdgeInsets.only(bottom: 6),
                    padding:  EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                         Icon(Icons.person, color: Colors.red, size: 23),
                         SizedBox(width: 8),
                        Text(name,style: TextStyle(fontSize: 20),),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}