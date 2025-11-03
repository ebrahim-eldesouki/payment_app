import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/payment_item_info.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/total_price_widget.dart';

import 'card_info_widget.dart';

class ThankYouCard extends StatelessWidget {
  const ThankYouCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: ShapeDecoration(
        color: const Color(0xFFD9D9D9),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 50, right: 20, left: 20,),
        child: Column(
          children: [
            const Text('Thank You !',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Your transaction was successful'),
            const SizedBox(
              height: 32,
            ),
            const PaymentItemInfo(
              title: 'Date',
              value: '01/8/2025',
            ),
            const SizedBox(
              height: 19,
            ),
            const PaymentItemInfo(
              title: 'Time',
              value: '10:15 AM',
            ),
            const SizedBox(
              height: 19,
            ),
            const PaymentItemInfo(
              title: 'To ',
              value: 'Mansoura',
            ),
            
            const Divider(
              height: 40,
              thickness: 2,
              color: Colors.black45,
            ),
            const TotalPrice(title: 'Total', value: r'$ 50.00 '),
            const SizedBox(
              height: 20,
            ),
            const CardInfoWidget(),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(
                  FontAwesomeIcons.barcode,
                  size: 64,
                ),
                Container(
                  width: 113,
                  height: 58,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(width: 1.50, color: Colors.red),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'PAID',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 24,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                        height: 0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
