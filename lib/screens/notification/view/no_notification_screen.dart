import 'package:flutter/material.dart';
import 'package:shop/constants.dart';

class NoNotificationScreen extends StatelessWidget {
  const NoNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(defaultPadding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.notifications_off_outlined, size: 64),
              SizedBox(height: defaultPadding),
              Text("No notifications yet",
                  style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height: defaultPadding / 2),
              Text("Order updates and offers will appear here.",
                  textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
