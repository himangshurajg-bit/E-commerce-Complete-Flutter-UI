import 'package:flutter/material.dart';
import 'package:shop/constants.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  String _selected = "card";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Payment method")),
      body: ListView(
        padding: const EdgeInsets.all(defaultPadding),
        children: [
          RadioListTile<String>(
            value: "card",
            groupValue: _selected,
            onChanged: (v) => setState(() => _selected = v!),
            title: const Text("Credit / Debit card"),
            subtitle: const Text("Visa, Mastercard, RuPay"),
          ),
          RadioListTile<String>(
            value: "wallet",
            groupValue: _selected,
            onChanged: (v) => setState(() => _selected = v!),
            title: const Text("Wallet balance"),
            subtitle: const Text("Pay from your FlutterShop wallet"),
          ),
          RadioListTile<String>(
            value: "cod",
            groupValue: _selected,
            onChanged: (v) => setState(() => _selected = v!),
            title: const Text("Cash on delivery"),
            subtitle: const Text("Pay when your order arrives"),
          ),
          const SizedBox(height: defaultPadding),
          OutlinedButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                  content: Text(
                      "Demo build: adding a new card is not connected yet.")),
            ),
            icon: const Icon(Icons.add_card_outlined),
            label: const Text("Add new card"),
          ),
        ],
      ),
    );
  }
}
