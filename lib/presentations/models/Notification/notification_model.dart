import 'package:flutter/material.dart';

/// Model for a single notification item
class NotificationItem {
  final String name;
  final String message;
  final String date;
  final Color avatarBackgroundColor;
  final String avatarImagePath;

  NotificationItem({
    required this.name,
    required this.message,
    required this.date,
    required this.avatarBackgroundColor,
    required this.avatarImagePath,
  });
}

/// Model for detailed notification messages
class NotificationMessage {
  final String date;
  final String message;

  NotificationMessage({
    required this.date,
    required this.message,
  });
}

/// Model for a person's complete notification data
class PersonNotificationData {
  final String name;
  final String avatarImagePath;
  final Color avatarBackgroundColor;
  final List<NotificationMessage> messages;

  PersonNotificationData({
    required this.name,
    required this.avatarImagePath,
    required this.avatarBackgroundColor,
    required this.messages,
  });
}