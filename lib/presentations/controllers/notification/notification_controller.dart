import 'package:get/get.dart';
import '../../data/Notification/notification_data.dart';
import '../../models/Notification/notification_model.dart';

class NotificationController extends GetxController {
  final RxBool isDetailView = false.obs;
  final RxString selectedName = ''.obs;
  final Rx<PersonNotificationData?> selectedPersonData = Rx<PersonNotificationData?>(null);

  void showDetail(String name) {
    selectedName.value = name;
    selectedPersonData.value = NotificationData.getPersonNotifications(name);
    isDetailView.value = true;
  }

  void showList() {
    isDetailView.value = false;
    selectedName.value = '';
    selectedPersonData.value = null;
  }
}