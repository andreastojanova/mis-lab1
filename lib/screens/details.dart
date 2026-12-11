import 'package:exam_schedule/models/exam.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget {
  final Exam exam;

  const DetailsPage({super.key, required this.exam});

  String _formatDateTime(DateTime dt) {
    final String day = dt.day.toString().padLeft(2, '0');
    final String month = dt.month.toString().padLeft(2, '0');
    final String hour = dt.hour.toString().padLeft(2, '0');
    final String minute = dt.minute.toString().padLeft(2, '0');
    return '$day.$month.${dt.year} in $hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final Duration remainingDuration = exam.date_and_time.difference(
      DateTime.now(),
    );
    final String remainingText;

    if (remainingDuration.isNegative) {
      remainingText = 'The exam is finished.';
    } else {
      final int days = remainingDuration.inDays;
      final int hours = remainingDuration.inHours % 24;
      remainingText = 'Remaining: $days days and $hours hours.';
    }
    final bool isPast = exam.date_and_time.isBefore(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: Text("Детали за испитот"),
        backgroundColor: Colors.deepPurple.shade100,
        foregroundColor: Colors.deepPurple.shade900,
      ),
      body: Padding(
        padding: EdgeInsets.all(15),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exam.subject_name, style: const TextStyle(fontSize: 20)),
            const Divider(),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_month,
                    color: Colors.pink,
                    size: 24.0,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      _formatDateTime(exam.date_and_time),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 15),
              child: Row(
                children: [
                  const Icon(Icons.room, color: Colors.pink, size: 24.0),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      exam.classrooms.join(', '),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: isPast ? Colors.grey.shade200 : Colors.red.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isPast ? Colors.grey.shade400 : Colors.red.shade200,
                ),
              ),
              child: Text(
                remainingText,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isPast ? Colors.grey.shade700 : Colors.red.shade900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
