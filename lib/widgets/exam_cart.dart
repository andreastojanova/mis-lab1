import 'package:exam_schedule/screens/details.dart';
import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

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

    String _formatDateTime(DateTime dt) {
      final String day = dt.day.toString().padLeft(2, '0');
      final String month = dt.month.toString().padLeft(2, '0');
      final String hour = dt.hour.toString().padLeft(2, '0');
      final String minute = dt.minute.toString().padLeft(2, '0');
      return '$day.$month.${dt.year} in $hour:$minute';
    }

    final bool isPast = exam.date_and_time.isBefore(DateTime.now());

    return Card(

      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: isPast ? Colors.grey : Colors.red.shade300,
          width: 3,
        ),
        borderRadius: BorderRadius.circular(15),
      ),

      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailsPage(exam: exam)),
          );
        },
        child: Padding(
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
                padding: const EdgeInsets.only(top: 8),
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


            ],
          ),
        ),
      ),
    );
  }
}
