import 'package:flutter/material.dart';
import 'package:shop/components/product/product_card.dart';
import 'package:shop/constants.dart';
import 'package:shop/models/product_model.dart';
import 'package:shop/route/route_constants.dart';

class OnSaleScreen extends StatelessWidget {
  const OnSaleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      ...demoPopularProducts,
      ...demoFlashSaleProducts,
      ...demoBestSellersProducts,
    ].where((p) => p.priceAfetDiscount != null).toList();
    return Scaffold(
      appBar: AppBar(title: const Text("On sale")),
      body: GridView.builder(
        padding: const EdgeInsets.all(defaultPadding),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200.0,
          mainAxisSpacing: defaultPadding,
          crossAxisSpacing: defaultPadding,
          childAspectRatio: 0.66,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return ProductCard(
            image: p.image,
            brandName: p.brandName,
            title: p.title,
            price: p.price,
            priceAfetDiscount: p.priceAfetDiscount,
            dicountpercent: p.dicountpercent,
            press: () =>
                Navigator.pushNamed(context, productDetailsScreenRoute),
          );
        },
      ),
    );
  }
}
