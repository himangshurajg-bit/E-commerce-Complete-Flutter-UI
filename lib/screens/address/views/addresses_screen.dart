import 'package:flutter/material.dart';
import 'package:shop/constants.dart';

class AddressesScreen extends StatefulWidget {
  const AddressesScreen({super.key});

  @override
  State<AddressesScreen> createState() => _AddressesScreenState();
}

class _AddressesScreenState extends State<AddressesScreen> {
  final List<String> _addresses = [
    "Home — Majpather No. 1, Guwahati, Assam",
    "Office — GS Road, Christian Basti, Guwahati",
  ];
  int _selected = 0;

  Future<void> _addAddress() async {
    final controller = TextEditingController();
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add new address"),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
              hintText: "Label, street, city, PIN code"),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Cancel")),
          ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text("Save")),
        ],
      ),
    );
    if (saved == true && controller.text.trim().isNotEmpty) {
      setState(() {
        _addresses.add(controller.text.trim());
        _selected = _addresses.length - 1;
      });
    }
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Addresses")),
      body: ListView.builder(
        padding: const EdgeInsets.all(defaultPadding),
        itemCount: _addresses.length,
        itemBuilder: (context, index) => RadioListTile<int>(
          value: index,
          groupValue: _selected,
          onChanged: (value) => setState(() => _selected = value!),
          title: Text(_addresses[index]),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(defaultPadding),
          child: ElevatedButton.icon(
            onPressed: _addAddress,
            icon: const Icon(Icons.add),
            label: const Text("Add new address"),
          ),
        ),
      ),
    );
  }
}
