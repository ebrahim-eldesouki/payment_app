import 'package:flutter/material.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/Payment_details_view_body.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/custom_app_bar.dart';

class PaymentDetailsView extends StatelessWidget {
  const PaymentDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        title: 'Payment Details',
        onTap: () {
          Navigator.pop(context);
        },
      ),
      body: const PaymentDetailsViewBody(),
    );
  }
}
