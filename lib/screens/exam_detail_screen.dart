import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({Key? key, required this.exam}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Duration diff = exam.dateTime.difference(DateTime.now());
    int days = diff.inDays;
    int hours = diff.inHours % 24;

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subject),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Предмет: ${exam.subject}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text("Датум и време: ${exam.dateTime.day}/${exam.dateTime.month}/${exam.dateTime.year} ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2,'0')}"),
            SizedBox(height: 8),
            Text("Простории: ${exam.rooms.join(', ')}"),
            SizedBox(height: 8),
            Text("Време до испитот: $days дена, $hours часа"),
          ],
        ),
      ),
    );
  }
}
