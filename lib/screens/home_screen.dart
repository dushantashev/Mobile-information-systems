import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  final List<Exam> exams = [
    Exam(subject: "Kalkulus", dateTime: DateTime(2025, 11, 20, 9, 0), rooms: ["Baraka 2.1"]),
    Exam(subject: "Diskretna", dateTime: DateTime(2024, 11, 20, 9, 0), rooms: ["Baraka 1"]),
    Exam(subject: "Web programiranje", dateTime: DateTime(2025, 11, 22, 14, 0), rooms: ["102", "Baraka2.1"]),
    Exam(subject: "Napredno programiranje", dateTime: DateTime(2025, 11, 25, 11, 0), rooms: ["113"]),
    Exam(subject: "Integrirani sistemi", dateTime: DateTime(2025, 11, 27, 10, 0), rooms: ["Baraka1", "Baraka2"]),
    Exam(subject: "Vestacka inteligencija", dateTime: DateTime(2025, 12, 1, 12, 0), rooms: ["AMF Mashinski"]),
    Exam(subject: "Strukturno programiranje", dateTime: DateTime(2025, 12, 3, 13, 0), rooms: ["AMF FINKI"]),
    Exam(subject: "Objekno Proramiranje", dateTime: DateTime(2025, 12, 5, 15, 0), rooms: ["215"]),
    Exam(subject: "Bazi na podatoci", dateTime: DateTime(2025, 12, 7, 9, 0), rooms: ["138"]),
    Exam(subject: "Web dizajn", dateTime: DateTime(2025, 12, 9, 10, 0), rooms: ["Baraka 2"]),
    Exam(subject: "Kontinuirani sistemi", dateTime: DateTime(2025, 12, 11, 11, 0), rooms: ["Baraka 1"]),
  ];

  @override
  Widget build(BuildContext context) {
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: Text("Распоред за испити - 221099"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: exams.length,
              itemBuilder: (context, index) {
                return ExamCard(exam: exams[index]);
              },
            ),
          ),
          Container(
            padding: EdgeInsets.all(12),
            color: Colors.grey[200],
            child: Text("Вкупно испити: ${exams.length}", style: TextStyle(fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }
}
