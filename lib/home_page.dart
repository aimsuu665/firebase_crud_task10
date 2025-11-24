import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  /// --- Add Item Dialog ---
  Future<void> openAddDialog() async {
    final nameController = TextEditingController();
    final qtyController = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Add item",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),

                TextField(
                  controller: nameController,
                  decoration:
                      const InputDecoration(labelText: "Name", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 10),

                TextField(
                  controller: qtyController,
                  decoration: const InputDecoration(
                      labelText: "Quantity", border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel"),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () async {
                        await db.collection("items").add({
                          "name": nameController.text,
                          "quantity": int.tryParse(qtyController.text) ?? 0,
                        });
                        Navigator.pop(context);
                      },
                      child: const Text("Save"),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  /// --- Edit Dialog ---
  Future<void> openEditDialog(String id, String name, int qty) async {
    final nameCtrl = TextEditingController(text: name);
    final qtyCtrl = TextEditingController(text: qty.toString());

    await showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Edit item",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),

                TextField(
                  controller: nameCtrl,
                  decoration:
                      const InputDecoration(labelText: "Name", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 10),

                TextField(
                  controller: qtyCtrl,
                  decoration:
                      const InputDecoration(labelText: "Quantity", border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel"),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () async {
                        await db.collection("items").doc(id).update({
                          "name": nameCtrl.text,
                          "quantity": int.tryParse(qtyCtrl.text) ?? 0,
                        });
                        Navigator.pop(context);
                      },
                      child: const Text("Update"),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  /// --- Delete ---
  Future<void> deleteItem(String id) async {
    await db.collection("items").doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text("Firebase Fructoso"),
      ),

      body: StreamBuilder(
        stream: db.collection("items").snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          return ListView(
            padding: const EdgeInsets.all(15),
            children: docs.map((doc) {
              final data = doc.data() as Map<String, dynamic>;

              return Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18)),
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(data["name"] ?? ""),
                  subtitle: Text("Quantity ${data["quantity"]}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          icon: const Icon(Icons.edit, color: Colors.orange),
                          onPressed: () =>
                              openEditDialog(doc.id, data["name"], data["quantity"])),
                      IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteItem(doc.id)),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: openAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
