import 'package:exam_schedule/models/exam.dart';
import 'package:exam_schedule/widgets/exam_cart.dart';
import 'package:flutter/cupertino.dart';

class ExamGrid extends StatefulWidget {
  final List<Exam> exam;

  const ExamGrid({super.key, required this.exam});


  @override
  State<StatefulWidget> createState() => _ExamGridState();
}

class _ExamGridState extends State<ExamGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          childAspectRatio: 200/244

        ),
        itemCount: widget.exam.length,
        itemBuilder: (context,index){
          return ExamCard(exam: widget.exam[index]);
        }


    );
  }

}