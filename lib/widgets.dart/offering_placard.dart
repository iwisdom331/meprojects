import 'package:flutter/material.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';

class OfferingCard extends StatelessWidget {
  final String title;
  final String accountNumber;
  final String accountName;
  final String bankName;

  const OfferingCard({
    super.key,
    required this.title,
    required this.accountNumber,
    required this.accountName,
    required this.bankName,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: Helper.getWidth(359, context),
          padding: EdgeInsets.zero,
          height: 137,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: const Color(0xff8163D6).withOpacity(.15),
                offset: const Offset(0, 8),
                blurRadius: 8,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(left: 18, top: 21),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyCustomText(
                        text: title,
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff4A4A4A),
                      ),
                      SizedBox(height: Helper.getHeight(13, context)),
                      MyCustomText(
                        text: accountName,
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                        color: const Color(0xff4A4A4A),
                      ),
                      MyCustomText(
                        text: accountNumber,
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                        color: const Color(0xff4A4A4A),
                      ),
                      MyCustomText(
                        text: bankName,
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                        color: const Color(0xff4A4A4A),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: -40,
          child: Container(
            margin: const EdgeInsets.only(left: 130, bottom: 27),
            height: Helper.getHeight(200, context),
            width: 180,
            child: Image.asset(
              'assets/image/phone_image.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }
}
