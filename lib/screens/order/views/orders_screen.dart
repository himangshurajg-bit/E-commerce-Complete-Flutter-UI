import 'package:flutter/material.dart';
import 'package:shop/components/order_process.dart';
import 'package:shop/components/order_status_card.dart';
import 'package:shop/constants.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(defaultPadding),
        children: const [
          OrderStatusCard(
            orderId: "924309",
            placedOn: "12 Jun 2026",
            orderStatus: OrderProcessStatus.done,
            processingStatus: OrderProcessStatus.done,
            packedStatus: OrderProcessStatus.done,
            shippedStatus: OrderProcessStatus.processing,
            deliveredStatus: OrderProcessStatus.notDoneYeat,
          ),
          SizedBox(height: defaultPadding),
          OrderStatusCard(
            orderId: "924210",
            placedOn: "28 May 2026",
            orderStatus: OrderProcessStatus.done,
            processingStatus: OrderProcessStatus.done,
            packedStatus: OrderProcessStatus.done,
            shippedStatus: OrderProcessStatus.done,
            deliveredStatus: OrderProcessStatus.done,
          ),
          SizedBox(height: defaultPadding),
          OrderStatusCard(
            orderId: "923877",
            placedOn: "02 May 2026",
            orderStatus: OrderProcessStatus.done,
            processingStatus: OrderProcessStatus.processing,
            packedStatus: OrderProcessStatus.notDoneYeat,
            shippedStatus: OrderProcessStatus.notDoneYeat,
            deliveredStatus: OrderProcessStatus.notDoneYeat,
          ),
        ],
      ),
    );
  }
}
