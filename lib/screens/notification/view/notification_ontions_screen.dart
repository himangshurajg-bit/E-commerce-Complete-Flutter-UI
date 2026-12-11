import 'package:flutter/material.dart';

class NotificationOptionsScreen extends StatefulWidget {
  const NotificationOptionsScreen({super.key});

  @override
  State<NotificationOptionsScreen> createState() =>
      _NotificationOptionsScreenState();
}

class _NotificationOptionsScreenState
    extends State<NotificationOptionsScreen> {
  bool _orders = true;
  bool _offers = false;
  bool _news = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notification options")),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text("Order updates"),
            subtitle: const Text("Shipping, delivery and return status"),
            value: _orders,
            onChanged: (v) => setState(() => _orders = v),
          ),
          SwitchListTile(
            title: const Text("Offers & sales"),
            subtitle: const Text("Flash sales and promo codes"),
            value: _offers,
            onChanged: (v) => setState(() => _offers = v),
          ),
          SwitchListTile(
            title: const Text("News & recommendations"),
            subtitle: const Text("New arrivals picked for you"),
            value: _news,
            onChanged: (v) => setState(() => _news = v),
          ),
        ],
      ),
    );
  }
}
