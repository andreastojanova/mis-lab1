
import 'package:exam_schedule/models/exam.dart';
import 'package:exam_schedule/screens/details.dart';
import 'package:exam_schedule/widgets/exam_grid.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exam Schedule App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: "/",
      routes: {
        "/":(context) => const MyHomePage(title: 'Распоред за испити - 233132'),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Exam> exams = [
    Exam(
      subject_name: 'Вештачка интелигенција',
      date_and_time: DateTime(2026, 11, 14, 9, 0),
      classrooms: ['Лаб 138'],
    ),
    Exam(
      subject_name: 'Оперативни системи',
      date_and_time: DateTime(2026, 11, 20, 11, 30),
      classrooms: ['Лаб 215', 'Лаб 200ab'],
    ),
    Exam(
      subject_name: 'Бази на податоци',
      date_and_time: DateTime(2026, 11, 25, 10, 0),
      classrooms: ['АМФ ФИНКИ'],
    ),
    Exam(
      subject_name: 'Мобилни информациски системи',
      date_and_time: DateTime(2026, 12, 5, 9, 0),
      classrooms: ['Лаб 138', 'Лаб 215'],
    ),
    Exam(
      subject_name: 'Дизајн и архитектура на софтвер',
      date_and_time: DateTime(2026, 12, 9, 10, 30),
      classrooms: ['Лаб 117'],
    ),
    Exam(
      subject_name: 'Веб програмирање',
      date_and_time: DateTime(2026, 12, 12, 14, 0),
      classrooms: ['Лаб 2', 'Лаб 3'],
    ),
    Exam(

      subject_name: 'Алгоритми и податочни структури',
      date_and_time: DateTime(2026, 12, 18, 8, 30),
      classrooms: ['Лаб 117'],
    ),
    Exam(
      subject_name: 'Компјутерски мрежи и безбедност',
      date_and_time: DateTime(2026, 12, 22, 13, 0),
      classrooms: ['Лаб 13'],
    ),
    Exam(
      subject_name: 'Инженерство на веб системи',
      date_and_time: DateTime(2026, 12, 28, 12, 0),
      classrooms: ['Лаб 2', 'Лаб 215'],
    ),
    Exam(
      subject_name: 'Структурно програмирање',
      date_and_time: DateTime(2027, 1, 6, 9, 30),
      classrooms: ['АМФ Машински', 'Лаб 138'],
    ),
  ];





  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Expanded(child: ExamGrid(exam: exams)),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.blue.shade300,
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                'Total exams: ${exams.length}',
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.blue.shade900,
                  letterSpacing: 0.3,
                ),
              ),
            )
          ],
        ),



      ),



    );

  }
}
