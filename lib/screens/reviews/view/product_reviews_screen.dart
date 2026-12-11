import 'package:flutter/material.dart';
import 'package:shop/components/review_card.dart';
import 'package:shop/constants.dart';

class ProductReviewsScreen extends StatelessWidget {
  const ProductReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const reviews = [
      ("Aisha R.", 5, "Great quality, exactly as shown. Delivery was fast.", "Jun 2026"),
      ("Rahul D.", 4, "Good fit and fabric. Size up if you are between sizes.", "May 2026"),
      ("Meera K.", 5, "Loved it. Packaging was neat and the colour matches.", "May 2026"),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Reviews")),
      body: ListView(
        padding: const EdgeInsets.all(defaultPadding),
        children: [
          const ReviewCard(
            rating: 4.3,
            numOfReviews: 128,
            numOfFiveStar: 80,
            numOfFourStar: 30,
            numOfThreeStar: 5,
            numOfTwoStar: 4,
            numOfOneStar: 1,
          ),
          const SizedBox(height: defaultPadding),
          for (final r in reviews)
            Padding(
              padding: const EdgeInsets.only(bottom: defaultPadding),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(child: Text(r.$1[0])),
                  const SizedBox(width: defaultPadding / 2),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.$1,
                            style: Theme.of(context).textTheme.titleSmall),
                        Row(children: [
                          for (int i = 0; i < 5; i++)
                            Icon(
                              i < r.$2 ? Icons.star : Icons.star_border,
                              size: 14,
                              color: primaryColor,
                            ),
                          const SizedBox(width: defaultPadding / 2),
                          Text(r.$4,
                              style: Theme.of(context).textTheme.bodySmall),
                        ]),
                        Text(r.$3),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
