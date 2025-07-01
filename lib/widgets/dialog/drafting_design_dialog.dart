import 'package:flutter/material.dart';

class DraftingDesignDialog extends StatelessWidget {
  const DraftingDesignDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Drafting"),
      content: Text('Are you sure you want to delete?'),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      backgroundColor: Colors.white,
      actions: [
        OutlinedButton(
          style: ButtonStyle(
            side: WidgetStateProperty.all(BorderSide(
              color: Colors.blue,
            )),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            foregroundColor: WidgetStateProperty.all(Colors.blue),
          ),
          onPressed: () => {
            Navigator.of(context).pop(false),
          },
          child: const Text(
            "Cancel",
          ),
        ),
        ElevatedButton(
          style: ButtonStyle(
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            backgroundColor: WidgetStateProperty.all(Colors.red),
            foregroundColor: WidgetStateProperty.all(Colors.white),
          ),
          onPressed: () => {
            Navigator.of(context).pop(true),
          },
          child: const Text(
            "Delete",
            // style: TextStyle(
            //   color: Colors.red,
            // ),
          ),
        )
      ],
    );
  }
}
