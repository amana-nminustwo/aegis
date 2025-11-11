import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/notification/notification_controller.dart';
import '../../data/Notification/notification_data.dart';
import 'widgets/notification_list_view.dart';
import 'widgets/notification_detail_view.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notifController = Get.put(NotificationController());

    return Obx(() {
      if (notifController.isDetailView.value &&
          notifController.selectedPersonData.value != null) {
        return NotificationDetailView(
          personData: notifController.selectedPersonData.value!,
          onBack: () => notifController.showList(),
        );
      } else {
        return NotificationListView(
          notifications: NotificationData.getAllNotifications(),
          onTap: (name) {
            notifController.showDetail(name);
          },
        );
      }
    });
  }
}