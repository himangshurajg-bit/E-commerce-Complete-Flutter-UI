import 'package:flutter/material.dart';
import 'package:shop/constants.dart';

import 'components/inches_size_table.dart';

class SizeGuideScreen extends StatelessWidget {
  const SizeGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const BackButton(),
                  const Spacer(),
                  Text("Size guide",
                      style: Theme.of(context).textTheme.titleSmall),
                  const Spacer(),
                  const SizedBox(width: 40),
                ],
              ),
              const SizedBox(height: defaultPadding),
              const InchesSizeTable(),
              const SizedBox(height: defaultPadding),
              const Text(
                  "Measurements are in inches. If you are between sizes, size up for a relaxed fit or down for a closer fit."),
            ],
          ),
        ),
      ),
    );
  }
}
