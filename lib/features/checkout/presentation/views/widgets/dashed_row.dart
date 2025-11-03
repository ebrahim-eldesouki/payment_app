
import 'package:flutter/material.dart';

class DashedRow extends StatelessWidget {
  const DashedRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
        children: List.generate(
      25,
      (index) => Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1),
          child: Container(
            color: Colors.black38,
            height: 1.5,
          ),
        ),
      ),
    ));
  }
}
