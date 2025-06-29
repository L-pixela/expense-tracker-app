import 'package:flutter/material.dart';

class ExpenseFormModal extends StatelessWidget {
  const ExpenseFormModal({super.key});

  Future<void> showFormModal(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) {
          final screenHeight = MediaQuery.of(context).size.height;

          return Padding(
            padding: EdgeInsets.only(
              bottom:
                  MediaQuery.of(context).viewInsets.bottom, // Handle Keyboards
            ),
            child: SizedBox(
              height: screenHeight * 0.6,
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  children: [
                    Text(
                      "Hello this is the custom Modal!",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:
          BoxDecoration(shape: BoxShape.rectangle, color: Colors.blueGrey),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: ElevatedButton(
                onPressed: () => showFormModal(context),
                child: Text("Show Modal")),
          )
        ],
      ),
    );
  }
}
