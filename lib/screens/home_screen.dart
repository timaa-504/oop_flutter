import 'package:flutter/material.dart';
import '../models/item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Item> items = [];
  int counter = 0;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  int? editIndex;

  void saveItem() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        if (editIndex == null) {
          // إضافة عنصر جديد
          items.add(Item(
              id: counter++,
              name: nameController.text,
              description: descController.text));
        } else {
          // تعديل عنصر موجود
          items[editIndex!] = Item(
              id: items[editIndex!].id,
              name: nameController.text,
              description: descController.text);
          editIndex = null;
        }
        nameController.clear();
        descController.clear();
      });
    }
  }

  void editItem(int index) {
    nameController.text = items[index].name;
    descController.text = items[index].description;
    setState(() {
      editIndex = index;
    });
  }

  void deleteItem(int index) {
    setState(() {
      items.removeAt(index);
      if (editIndex == index) {
        editIndex = null;
        nameController.clear();
        descController.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[50],
      appBar: AppBar(
        title: const Text('Home Screen'),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(
                            labelText: 'Name', icon: Icon(Icons.text_fields)),
                        validator: (value) =>
                        value == null || value.isEmpty ? 'Enter name' : null,
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: descController,
                        decoration: const InputDecoration(
                            labelText: 'Description',
                            icon: Icon(Icons.description)),
                        validator: (value) => value == null || value.isEmpty
                            ? 'Enter description'
                            : null,
                      ),
                      const SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: saveItem,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 30, vertical: 12),
                        ),
                        child: Text(editIndex == null ? 'Add Item' : 'Update Item'),
                      )
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: items.isEmpty
                  ? const Center(
                child: Text('No items yet!',
                    style: TextStyle(fontSize: 18, color: Colors.grey)),
              )
                  : ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        title: Text(items[index].name,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold)),
                        subtitle: Text(items[index].description),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                                icon: const Icon(Icons.edit,
                                    color: Colors.blue),
                                onPressed: () => editItem(index)),
                            IconButton(
                                icon: const Icon(Icons.delete,
                                    color: Colors.red),
                                onPressed: () => deleteItem(index)),
                          ],
                        ),
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
