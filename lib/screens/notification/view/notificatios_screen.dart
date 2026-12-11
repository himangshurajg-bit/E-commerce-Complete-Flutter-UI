import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      ("Order shipped", "Your order #924309 is on its way.", "2h ago"),
      ("Price drop", "An item in your wishlist dropped by 20%.", "1d ago"),
      ("New offer", "Flash sale: up to 40% off selected products.", "3d ago"),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) => ListTile(
          leading: const Icon(Icons.notifications_outlined),
          title: Text(items[index].$1),
          subtitle: Text(items[index].$2),
          trailing: Text(items[index].$3,
              style: Theme.of(context).textTheme.bodySmall),
        ),
      ),
    );
  }
}
