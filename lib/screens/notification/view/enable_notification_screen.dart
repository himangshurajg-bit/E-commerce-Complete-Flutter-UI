import 'package:flutter/material.dart';
import 'package:shop/constants.dart';
import 'package:shop/route/route_constants.dart';

class EnableNotificationScreen extends StatelessWidget {
  const EnableNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: Padding(
        padding: const EdgeInsets.all(defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.notifications_outlined, size: 64),
            const SizedBox(height: defaultPadding),
            Text("Stay in the loop",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: defaultPadding / 2),
            const Text(
              "Enable notifications to get order updates, price drops and flash-sale alerts.",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: defaultPadding),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, notificationsScreenRoute),
              child: const Text("Enable notifications"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Not now"),
            ),
          ],
        ),
      ),
    );
  }
}
