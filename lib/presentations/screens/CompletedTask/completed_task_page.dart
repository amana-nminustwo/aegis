import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controllers/navigation/navigation_controller.dart';
import '../../data/SubmittedTask/task_data.dart';
import 'widgets/completed_task_widget.dart';

class CompletedTask extends StatelessWidget {
  const CompletedTask({super.key});

  @override
  Widget build(BuildContext context) {
    final navController = Get.find<NavigationController>();

    //  Filter only approved tasks
    final approvedTasks =
    submittedTasks.where((task) => task.isApproved).toList();

    return Column(
      children: [
        // Fixed Top Bar
        SafeArea(
          bottom: false,
          child: Container(
            color: const Color(0XFFFEFDFE),
            padding:
            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.fromBorderSide(
                        BorderSide(color: Colors.black, width: 2),
                      ),
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
                  onPressed: () => navController.changeIndex(index: 0),
                ),
              ],
            ),
          ),
        ),

        // ✅ Scrollable section (heading + task list)
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 20),
            itemCount: approvedTasks.isNotEmpty
                ? approvedTasks.length + 1 // +1 for heading
                : 1, // show empty message if no tasks
            itemBuilder: (context, index) {
              if (approvedTasks.isEmpty) {
                // 🪣 No tasks case
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 100),
                    child: Text(
                      "No completed tasks yet!",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                );
              }

              if (index == 0) {
                // 🏷️ Heading
                return Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                  child: Text(
                    "COMPLETED TASKS",
                    style: const TextStyle(
                      fontFamily: 'Wilker',
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Colors.black,
                    ),
                  ),
                );
              }

              // ✅ Task Cards
              final task = approvedTasks[index - 1];
              return Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: CompletedTaskWidget(
                  index: submittedTasks.indexOf(task),
                  title: task.title,
                  description: task.description,
                  completedTime: task.completedTime,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
