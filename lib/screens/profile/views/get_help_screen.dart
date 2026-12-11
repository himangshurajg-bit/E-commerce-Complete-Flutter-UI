import 'package:flutter/material.dart';
import 'package:shop/constants.dart';

class GetHelpScreen extends StatelessWidget {
  const GetHelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const faqs = [
      ("How do I track my order?",
       "Open Profile > Orders. Each demo order shows Ordered, Processing, Packed, Shipped and Delivered stages."),
      ("What is the return policy?",
       "Unused or defective items can be returned by mail or at a store. Made-to-order items cannot be returned."),
      ("How do I change my address?",
       "Open Profile > Addresses, pick an address, or add a new one with the button at the bottom."),
      ("Is this a real store?",
       "No. This is a demo UI build — checkout, payments and orders are illustrative only and no real order is placed."),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Get help / FAQ")),
      body: ListView.builder(
        padding: const EdgeInsets.all(defaultPadding),
        itemCount: faqs.length,
        itemBuilder: (context, index) => ExpansionTile(
          title: Text(faqs[index].$1),
          children: [
            ListTile(title: Text(faqs[index].$2)),
          ],
        ),
      ),
    );
  }
}
