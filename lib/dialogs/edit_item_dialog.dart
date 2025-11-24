import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> showEditDialog(
  BuildContext context,
  String id,
  String currentName,
  String currentQty,
) {
  final TextEditingController nameController =
      TextEditingController(text: currentName);
  final TextEditingController qtyController =
      TextEditingController(text: currentQty);

  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Edit item"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: qtyController,
              decoration: const InputDecoration(labelText: "Quantity"),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection("items")
                  .doc(id)
                  .update({
                "name": nameController.text.trim(),
                "quantity": int.tryParse(qtyController.text) ?? 0,
              });

              Navigator.pop(context); // AUTO CLOSE after update
            },
            child: const Text("Update"),
          ),
        ],
      );
    },
  );
}
