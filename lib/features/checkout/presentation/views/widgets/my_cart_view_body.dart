import 'package:flutter/material.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/custom_app_bar.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/custom_button.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/order_info_item.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/payment_method_list_view.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/total_price_widget.dart';

class MyCartViewBody extends StatelessWidget {
  const MyCartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        title: 'My Cart',
        onTap: () {
          Navigator.of(context).pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(
              height: 5,
            ),
            Expanded(
              child: Image.asset(
                'assets/images/basket.png',
                height: 300,
              ),
            ),
            const SizedBox(
              height: 25,
            ),
            const OrderInfoItem(
              title: 'Order Subtotal',
              value: r'$42.97',
            ),
            const SizedBox(
              height: 8,
            ),
            const OrderInfoItem(
              title: 'Discount',
              value: r'$0',
            ),
            const SizedBox(
              height: 8,
            ),
            const OrderInfoItem(
              title: 'Shipping',
              value: r'$8',
            ),
            const SizedBox(
              height: 8,
            ),
            const Divider(
              indent: 20,
              endIndent: 20,
              thickness: 3,
              color: Colors.black38,
            ),
            const SizedBox(
              height: 8,
            ),
            const TotalPrice(title: 'Total', value: r'$50.97'),
            const SizedBox(
              height: 15,
            ),
            CustomButton(
              title: 'Complete Payment',
              onTap: () {
                // Navigator.of(context).push(
                //   MaterialPageRoute(
                //     builder: (context) => const PaymentDetailsView(),
                //   ),
                // );
                showModalBottomSheet(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                    context: context,
                    builder: (context) {
                      return const PaymentViewBottomSheet();
                    });
                {}
              },
            ),
            const SizedBox(
              height: 25,
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentViewBottomSheet extends StatelessWidget {
  const PaymentViewBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(15.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 20,
          ),
          PaymentMethodListView(),
          SizedBox(
            height: 30,
          ),
          CustomButton(title: 'Continue')
        ],
      ),
    );
  }
}
