import 'package:flutter/material.dart';
import '../models/activity.dart';

class ActivityTile extends StatelessWidget {
  final Activity activity;
  const ActivityTile({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.local_activity),
      title: Text(activity.title),
      subtitle: Text("${activity.category} • ${activity.description}"),
    );
  }
}
