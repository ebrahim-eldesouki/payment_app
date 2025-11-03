import 'package:flutter/material.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/custom_app_bar.dart';
import 'package:payment_app/features/checkout/presentation/views/widgets/thank_you_view_body.dart';

class ThankYouView extends StatefulWidget {
  const ThankYouView({super.key});

  @override
  State<ThankYouView> createState() => _ThankYouViewState();
}

class _ThankYouViewState extends State<ThankYouView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        title: '',
        onTap: () {
          Navigator.pop(context);
          setState(() {
            
          });
        },
      ),
      backgroundColor: Colors.white,
      body: Transform.translate(
          offset: const Offset(0, -18), child: const ThankYouViewBody()),
    );
  }
}
