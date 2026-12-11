import 'package:flutter/material.dart';
import 'package:shop/constants.dart';
import 'package:shop/route/route_constants.dart';

class ThanksForOrderScreen extends StatelessWidget {
  const ThanksForOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(defaultPadding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle_outline,
                  size: 72, color: successColor),
              const SizedBox(height: defaultPadding),
              Text("Thank you for your order!",
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: defaultPadding / 2),
              const Text(
                  "This is a demo checkout — no payment was taken and no order was placed. Track demo orders under Profile > Orders.",
                  textAlign: TextAlign.center),
              const SizedBox(height: defaultPadding),
              ElevatedButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                    context, entryPointScreenRoute, (route) => false),
                child: const Text("Back to shopping"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
