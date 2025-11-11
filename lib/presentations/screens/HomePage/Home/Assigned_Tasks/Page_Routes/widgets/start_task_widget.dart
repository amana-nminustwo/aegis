import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../task_starting_page.dart';

class StartTask extends StatelessWidget {
  final String title;
  final String description;
  final String assignedby;
  final String deadline;
  final bool isRework;

  const StartTask({
    super.key,
    required this.title,
    required this.description,
    required this.assignedby,
    required this.deadline,
    required this.isRework,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(
              () => TaskStartingPage(
            title: title,
            description: description,
            assignedby: assignedby,
            deadline: deadline,
            isRework: isRework,
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.black, // Black background
          borderRadius: BorderRadius.circular(2),
          border: const Border(
            top: BorderSide(color: Colors.white, width: 2), // White border for contrast
            left: BorderSide(color: Colors.white, width: 2),
            right: BorderSide(color: Colors.white, width: 4),
            bottom: BorderSide(color: Colors.white, width: 4),
          ),
        ),
        child: Center(
          child: Center(
            child: Text(
              "START TASK",
              style: const TextStyle(
                fontFamily: 'Wilker',
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
