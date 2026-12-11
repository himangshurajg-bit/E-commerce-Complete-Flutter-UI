import 'package:flutter/material.dart';
import 'package:shop/components/product/product_card.dart';
import 'package:shop/constants.dart';
import 'package:shop/models/product_model.dart';
import 'package:shop/route/route_constants.dart';

import 'components/search_form.dart';

List<ProductModel> get _allProducts {
  final seen = <String>{};
  final out = <ProductModel>[];
  for (final p in [
    ...demoPopularProducts,
    ...demoFlashSaleProducts,
    ...demoBestSellersProducts,
    ...kidsProducts,
  ]) {
    if (seen.add(p.image + p.title)) out.add(p);
  }
  return out;
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = "";

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final results = q.isEmpty
        ? _allProducts
        : _allProducts
            .where((p) =>
                p.title.toLowerCase().contains(q) ||
                p.brandName.toLowerCase().contains(q))
            .toList();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(defaultPadding),
          child: Column(
            children: [
              SearchForm(
                autofocus: true,
                onChanged: (value) =>
                    setState(() => _query = value ?? ""),
              ),
              const SizedBox(height: defaultPadding),
              Expanded(
                child: results.isEmpty
                    ? const Center(
                        child: Text("No products match your search."))
                    : GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 200.0,
                          mainAxisSpacing: defaultPadding,
                          crossAxisSpacing: defaultPadding,
                          childAspectRatio: 0.66,
                        ),
                        itemCount: results.length,
                        itemBuilder: (context, index) {
                          final p = results[index];
                          return ProductCard(
                            image: p.image,
                            brandName: p.brandName,
                            title: p.title,
                            price: p.price,
                            priceAfetDiscount: p.priceAfetDiscount,
                            dicountpercent: p.dicountpercent,
                            press: () => Navigator.pushNamed(
                                context, productDetailsScreenRoute),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
