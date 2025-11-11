import 'package:aegis/presentations/screens/HomePage/Home/Assigned_Tasks/Page_Routes/widgets/task_submission_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../controllers/assigned_task/task_starting_controller.dart';
import 'widgets/assigned_task_detail_page.dart';
import 'widgets/end_task_widget.dart';

class TaskStartingPage extends StatelessWidget {
  final String title;
  final String description;
  final String assignedby;
  final String deadline;
  final bool isRework;

  const TaskStartingPage({
    super.key,
    required this.title,
    required this.description,
    required this.assignedby,
    required this.deadline,
    required this.isRework,
  });

  @override
  Widget build(BuildContext context) {
    final TaskStartingController controller = Get.put(TaskStartingController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// Back Button
              Align(
                alignment: Alignment.topLeft,
                child: ElevatedButton(
                  onPressed: () {
                    Get.off(
                          () => AssignedTaskDetailPage(
                        title: title,
                        description: description,
                        assignedby: assignedby,
                        deadline: deadline,
                        isRework: isRework,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(10),
                    backgroundColor: Colors.white,
                    elevation: 0,
                    side: const BorderSide(color: Colors.black, width: 2),
                  ),
                  child: const Icon(Icons.arrow_back, color: Colors.black),
                ),
              ),
              const SizedBox(height: 40),
              /// Title
              const Text(
                "YOUR TASK WILL START IN",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Wilker',
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 5),
              /// Countdown or GO! text
              Obx(() => controller.showGo.value
                  ? const Text(
                "GO!",
                style: TextStyle(
                  fontFamily: 'Wilker',
                  fontSize: 50,
                  fontWeight: FontWeight.w900,
                  color: Colors.green,
                ),
              )
                  : Text(
                "${controller.countdown.value}",
                style: const TextStyle(
                  fontFamily: 'Wilker',
                  fontSize: 50,
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                ),
              )),
              Container(
                width: 80,
                height: 80,
                margin: const EdgeInsets.only(right: 8),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/bulb.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              /// Timer Box
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    decoration: BoxDecoration(
                      border: const Border(
                        top: BorderSide(color: Colors.black, width: 2),
                        left: BorderSide(color: Colors.black, width: 2),
                        right: BorderSide(color: Colors.black, width: 4),
                        bottom: BorderSide(color: Colors.black, width: 4),
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Center(
                      child: Obx(() => Text(
                        controller.isCountdownComplete.value
                            ? controller.timerText.value
                            : "00:00:00",
                        style: const TextStyle(
                          fontFamily: 'Wilker',
                          fontSize: 45,
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                        ),
                      )),
                    ),
                  ),
                  Positioned(
                    top: -36,
                    left: 20,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/twinkle.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50),
              /// End Task Button
              EndTaskWidget(
                onPressed: () {
                  final formattedTime = controller.getFormattedTime();
                  Get.to(
                        () => TaskSubmissionPage(
                      title: title,
                      description: description,
                      assignedby: assignedby,
                      deadline: deadline,
                      isRework: isRework,
                      elapsedTime: formattedTime,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
