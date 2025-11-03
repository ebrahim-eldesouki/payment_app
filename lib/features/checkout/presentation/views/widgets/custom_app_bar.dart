import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:payment_app/core/utils/styles.dart';

AppBar customAppBar({required String title, void Function()? onTap}) {
  void Function()? onTap;
  return AppBar(
    toolbarHeight: 30,
    leading: GestureDetector(
      onTap: onTap,
      child: Center(
        child: SvgPicture.asset('assets/images/Arrow 1.svg'),
      ),
    ),
    centerTitle: true,
    title: Text(
      title,
      style: Styles.style25,
    ),
  );
}
