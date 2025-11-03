import 'package:flutter/material.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/payment_method_item.dart';

class PaymentMethodListView extends StatefulWidget {
  const PaymentMethodListView({super.key});

  @override
  State<PaymentMethodListView> createState() => _PaymentMethodListViewState();
}

class _PaymentMethodListViewState extends State<PaymentMethodListView> {
  final List<String> paymentMethodsItem = [
    'assets/images/card1.svg',
    'assets/images/card2.svg',
    'assets/images/card3.svg',
  ];
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: ListView.builder(
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(left: 15),
            child: GestureDetector(
              onTap: () {
                activeIndex = index;

                setState(() {});
              },
              child: PaymentMethodItem(
                image: paymentMethodsItem[index],
                isActive: activeIndex == index,
              ),
            ),
          );
        },
        itemCount: paymentMethodsItem.length,
        scrollDirection: Axis.horizontal,
      ),
    );
  }
}
