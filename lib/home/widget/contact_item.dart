import 'package:flutter/material.dart';

import '../../utils/constant.dart';

class ContactItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const ContactItem({required this.icon, required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    //  double padding = MediaQuery.of(context).size.width*0.13;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: ( ConstantApp.isWebMobile || ConstantApp.getWidth(context) < 800 ) ? 25 : 30,
            color: Colors.white,
          ),
          const SizedBox(
            height: 20,
          ),
          SelectableText(
            text,
            maxLines: 2,
            style: ConstantApp.getTextStyle(
                context: context,
                color: Colors.white,
                fontWeight: FontWeight.bold,
               size: ( ConstantApp.isWebMobile || ConstantApp.getWidth(context) < 800 ) ? 22 : 12

            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
