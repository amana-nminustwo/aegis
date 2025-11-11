class Task {
  final String title;
  final String description;
  final bool isApproved;
  final String? completedTime; // ✅ New field (optional)

  Task({
    required this.title,
    required this.description,
    required this.isApproved,
    this.completedTime,
  });
}
