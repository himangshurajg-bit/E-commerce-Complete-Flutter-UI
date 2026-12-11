import 'package:flutter/material.dart';
import 'package:shop/components/network_image_with_loader.dart';
import 'package:shop/constants.dart';
import 'package:shop/models/product_model.dart';
import 'package:shop/route/route_constants.dart';

class _CartItem {
  _CartItem(this.product, this.qty);
  final ProductModel product;
  int qty;
  double get lineTotal =>
      (product.priceAfetDiscount ?? product.price) * qty;
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<_CartItem> _items = [
    _CartItem(demoPopularProducts[0], 1),
    _CartItem(demoPopularProducts[2], 2),
  ];

  double get _subtotal => _items.fold(0, (sum, item) => sum + item.lineTotal);

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.shopping_bag_outlined, size: 64),
                const SizedBox(height: defaultPadding),
                Text("Your cart is empty",
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: defaultPadding / 2),
                const Text("Add products from Home to see them here."),
                const SizedBox(height: defaultPadding),
                ElevatedButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, entryPointScreenRoute),
                  child: const Text("Continue shopping"),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return Scaffold(
      body: ListView.separated(
        padding: const EdgeInsets.all(defaultPadding),
        itemCount: _items.length,
        separatorBuilder: (_, __) => const SizedBox(height: defaultPadding),
        itemBuilder: (context, index) {
          final item = _items[index];
          final p = item.product;
          return Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(defaultBorderRadious),
              side: BorderSide(color: Theme.of(context).dividerColor),
            ),
            child: Padding(
              padding: const EdgeInsets.all(defaultPadding / 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 72,
                    height: 72,
                    child: NetworkImageWithLoader(p.image,
                        radius: defaultBorderRadious),
                  ),
                  const SizedBox(width: defaultPadding / 2),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.brandName.toUpperCase(),
                            style: Theme.of(context).textTheme.bodySmall),
                        Text(p.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleSmall),
                        const SizedBox(height: defaultPadding / 4),
                        Row(
                          children: [
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(Icons.remove, size: 18),
                              onPressed: item.qty > 1
                                  ? () =>
                                      setState(() => item.qty--)
                                  : null,
                            ),
                            Text("${item.qty}"),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(Icons.add, size: 18),
                              onPressed: () => setState(() => item.qty++),
                            ),
                            const Spacer(),
                            Text("\$${item.lineTotal.toStringAsFixed(2)}",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(color: primaryColor)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => setState(() => _items.removeAt(index)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(defaultPadding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Subtotal"),
                  Text("\$${_subtotal.toStringAsFixed(2)}",
                      style: Theme.of(context).textTheme.titleMedium),
                ],
              ),
              const SizedBox(height: defaultPadding / 2),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, thanksForOrderScreenRoute),
                  child: const Text("Checkout"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
