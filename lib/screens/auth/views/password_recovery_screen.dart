import 'package:flutter/material.dart';
import 'package:shop/constants.dart';

class PasswordRecoveryScreen extends StatelessWidget {
  const PasswordRecoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(title: const Text("Forgot password")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(defaultPadding),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                    "Enter the email address linked to your account and we will send you a reset link."),
                const SizedBox(height: defaultPadding),
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(hintText: "Email address"),
                  validator: (v) => emaildValidator(v),
                ),
                const SizedBox(height: defaultPadding),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text(
                                "Demo build: reset link would be sent to your email.")),
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Send reset link"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
