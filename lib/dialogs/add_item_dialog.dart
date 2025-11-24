import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void showAddDialog(BuildContext context) {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController qtyCtrl = TextEditingController();

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Add Item"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: "Item Name"),
            ),
            TextField(
              controller: qtyCtrl,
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
              if (nameCtrl.text.trim().isEmpty ||
                  qtyCtrl.text.trim().isEmpty) {
                return; // do nothing unless fields are filled
              }

              await FirebaseFirestore.instance.collection("items").add({
                "name": nameCtrl.text.trim(),
                "quantity": int.parse(qtyCtrl.text.trim()),
              });

              Navigator.pop(context); // ✅ should close dialog
            },
            child: const Text("Save"),
          ),
        ],
      );
    },
  );
}
