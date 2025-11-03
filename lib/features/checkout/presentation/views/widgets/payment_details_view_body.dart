import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/custom_button.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/custom_credit_card.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/payment_method_list_view.dart';

import '../thank_you_view.dart';

class PaymentDetailsViewBody extends StatefulWidget {
  const PaymentDetailsViewBody({super.key});

  @override
  State<PaymentDetailsViewBody> createState() => _PaymentDetailsViewBodyState();
}

class _PaymentDetailsViewBodyState extends State<PaymentDetailsViewBody> {
  final GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(slivers: [
      const SliverToBoxAdapter(
        child: PaymentMethodListView(),
      ),
      SliverToBoxAdapter(
        child: CustomCreditCard(
          formKey: formKey,
          autovalidateMode: autovalidateMode,
        ),
      ),
      SliverFillRemaining(
        hasScrollBody: false,
        child: Align(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: CustomButton(
              onTap: () {
                if (formKey.currentState!.validate()) {
                  formKey.currentState!.save();
                  log('payment');
                } else {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (context) => const ThankYouView()),
                  );
                  autovalidateMode = AutovalidateMode.always;
                  setState(() {});
                }
              },
              title: 'payment',
            ),
          ),
        ),
      )
    ]);
  }
}
