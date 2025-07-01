import 'package:flutter/material.dart';

class AppDeleteDialog extends StatelessWidget {
  final String title;
  final String label;
  const AppDeleteDialog({super.key, required this.title, required this.label});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text('Are you sure you want to delete "$label"?'),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      backgroundColor: Colors.white,
      actions: [
        TextButton(
          onPressed: () => {
            Navigator.of(context).pop(false),
          },
          child: const Text(
            "Cancel",
            style: TextStyle(
              color: Colors.blue,
            ),
          ),
        ),
        TextButton(
          onPressed: () => {
            Navigator.of(context).pop(true),
          },
          child: const Text(
            "Delete",
            style: TextStyle(
              color: Colors.red,
            ),
          ),
        )
      ],
    );
  }
}
