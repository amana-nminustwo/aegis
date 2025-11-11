import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../controllers/navigation/navigation_controller.dart';
import '../../../models/Notification/notification_model.dart';
import 'notification_widget.dart';

class NotificationListView extends StatelessWidget {
  final List<NotificationItem> notifications;
  final Function(String name) onTap;

  const NotificationListView({
    super.key,
    required this.notifications,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final navController = Get.find<NavigationController>();

    return Column(
      children: [
        SafeArea(
          bottom: false,
          child: Container(
            color: const Color(0XFFFEFDFE),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 20),
            itemCount: notifications.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Text(
                    "NOTIFICATIONS",
                    style: const TextStyle(
                      fontFamily: 'Wilker',
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Colors.black,
                    ),
                  ),
                );
              }
              final notif = notifications[index - 1];
              final isLast = index == notifications.length;

              return NotificationWidget(
                name: notif.name,
                message: notif.message,
                date: notif.date,
                avatarBackgroundColor: notif.avatarBackgroundColor,
                avatarImagePath: notif.avatarImagePath,
                isLast: isLast,
                onTap: () => onTap(notif.name),
              );
            },
          ),
        ),
      ],
    );
  }
}