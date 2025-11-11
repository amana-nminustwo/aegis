import 'package:flutter/material.dart';
import '../../models/Notification/notification_model.dart';

class NotificationData {
  /// Map to store detailed notifications for each person
  static final Map<String, PersonNotificationData> personNotifications = {
    "ALEENA": PersonNotificationData(
      name: "ALEENA",
      avatarImagePath: "assets/images/aleena.png",
      avatarBackgroundColor: Colors.blue,
      messages: [
        NotificationMessage(
          date: "Oct 10",
          message:
          "Profile page accepted by admin. You can start working on the next task.",
        ),
        NotificationMessage(
          date: "Yesterday",
          message: "Your task submission is under review by the team lead.",
        ),
        NotificationMessage(
          date: "10:00 AM",
          message:
          "Profile page accepted by admin. You can start working on the next task that has been added to your assigned tasks.",
        ),
        NotificationMessage(
          date: "2 days ago",
          message: "New design guidelines have been updated. Please check the documentation.",
        ),
      ],
    ),
    "SREELAKSHMI": PersonNotificationData(
      name: "SREELAKSHMI",
      avatarImagePath: "assets/images/sreelakshmi.png",
      avatarBackgroundColor: Colors.pink,
      messages: [
        NotificationMessage(
          date: "Today",
          message: "Home page design has been rejected. Please review the feedback and make necessary changes.",
        ),
        NotificationMessage(
          date: "Yesterday",
          message: "Admin has requested revision on the color scheme for the landing page.",
        ),
        NotificationMessage(
          date: "Oct 8",
          message: "Your previous task for the dashboard was approved with excellent ratings.",
        ),
      ],
    ),
    "ALAN": PersonNotificationData(
      name: "ALAN",
      avatarImagePath: "assets/images/alen.png",
      avatarBackgroundColor: Colors.purple,
      messages: [
        NotificationMessage(
          date: "2 hours ago",
          message: "Rework required for Login page. The authentication flow needs to be simplified.",
        ),
        NotificationMessage(
          date: "Yesterday",
          message: "Team lead has added comments on your UI design. Please check and update.",
        ),
        NotificationMessage(
          date: "Oct 9",
          message: "Your signup page design has been approved. Great work on the user experience!",
        ),
        NotificationMessage(
          date: "Oct 7",
          message: "New project assigned: E-commerce mobile app. Check your task list for details.",
        ),
      ],
    ),
    "ALBIN": PersonNotificationData(
      name: "ALBIN",
      avatarImagePath: "assets/images/albin.png",
      avatarBackgroundColor: Colors.green,
      messages: [
        NotificationMessage(
          date: "Just now",
          message: "New work has been added to your task list. Priority: High. Deadline: Oct 15.",
        ),
        NotificationMessage(
          date: "1 hour ago",
          message: "Admin assigned you to the new dashboard redesign project.",
        ),
        NotificationMessage(
          date: "Yesterday",
          message: "Your settings page implementation was excellent. Keep up the good work!",
        ),
      ],
    ),
  };

  /// Get all notification items for the list view
  static List<NotificationItem> getAllNotifications() {
    return [
      NotificationItem(
        name: "ALEENA",
        message: "Profile page accepted",
        date: "20/10/2025",
        avatarBackgroundColor: Colors.blue,
        avatarImagePath: "assets/images/aleena.png",
      ),
      NotificationItem(
        name: "SREELAKSHMI",
        message: "Home page rejected",
        date: "20/10/2025",
        avatarBackgroundColor: Colors.pink,
        avatarImagePath: "assets/images/sreelakshmi.png",
      ),
      NotificationItem(
        name: "ALAN",
        message: "Rework for Login page",
        date: "20/10/2025",
        avatarBackgroundColor: Colors.purple,
        avatarImagePath: "assets/images/alen.png",
      ),
      NotificationItem(
        name: "ALBIN",
        message: "New work Added",
        date: "20/10/2025",
        avatarBackgroundColor: Colors.green,
        avatarImagePath: "assets/images/albin.png",
      ),
      NotificationItem(
        name: "ALEENA",
        message: "Task under review",
        date: "19/10/2025",
        avatarBackgroundColor: Colors.blue,
        avatarImagePath: "assets/images/aleena.png",
      ),
      NotificationItem(
        name: "SREELAKSHMI",
        message: "Color scheme revision needed",
        date: "19/10/2025",
        avatarBackgroundColor: Colors.pink,
        avatarImagePath: "assets/images/sreelakshmi.png",
      ),
      NotificationItem(
        name: "ALAN",
        message: "Comments added to your design",
        date: "19/10/2025",
        avatarBackgroundColor: Colors.purple,
        avatarImagePath: "assets/images/alen.png",
      ),
    ];
  }

  /// Get detailed notifications for a specific person
  static PersonNotificationData? getPersonNotifications(String name) {
    return personNotifications[name.toUpperCase()];
  }
}