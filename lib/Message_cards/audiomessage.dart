import 'package:flutter/material.dart';
import 'package:trademore_app/model/messages.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';

class AudioMessageCard extends StatelessWidget {
  final AudioMessage audio;
  const AudioMessageCard({super.key, required this.audio});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Helper.getWidth(409, context),
      height: Helper.getHeight(180.2, context),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            width: Helper.getWidth(127, context),
            height: Helper.getHeight(180.2, context),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  blurRadius: 4,
                  spreadRadius: 4,
                  offset: (const Offset(0, 4)),
                  color: Colors.black.withOpacity(.25),
                )
              ],
              image: DecorationImage(
                image: AssetImage(audio.thumbnailPath),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          SizedBox(
            height: Helper.getHeight(8.5, context),
          ),
          Expanded(
            child: MyCustomText(
              text: audio.title,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
