import 'package:flutter/material.dart';

import 'dashed_row.dart';
import 'thank_you_card.dart';

class ThankYouViewBody extends StatelessWidget {
  const ThankYouViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20,left: 20 ,top : 69),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
         const  ThankYouCard(),
          Positioned(
            left: -20,
            bottom: MediaQuery.sizeOf(context).height * .16,
            child: const CircleAvatar(
              backgroundColor: Colors.white,
            ),
          ),
          Positioned(
            right: -20,
            bottom: MediaQuery.sizeOf(context).height * .16,
            child: const CircleAvatar(
              backgroundColor: Colors.white,
            ),
          ),
          const Positioned(
            top: -50,
            left: 0,
            right: 0,
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFFD9D9D9),
              child: CircleAvatar(
                radius: 42,
                backgroundColor: Colors.green,
                child: Icon(
                  color: Colors.white,
                  Icons.check,
                  size: 60,
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: MediaQuery.of(context).size.height * .19,
            
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child:  DashedRow(),
            ),
          ),
        ],
      ),
    );
  }
}
