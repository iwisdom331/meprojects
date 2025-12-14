import 'package:flutter/material.dart';
import 'package:trademore_app/model/messages.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';

class VideoMessageCard extends StatelessWidget {
  final VideoMessage video;
  const VideoMessageCard({super.key, required this.video});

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
          Expanded(
            child: Container(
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
                  image: AssetImage(video.thumbnailPath),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          SizedBox(
            height: Helper.getHeight(8.5, context),
          ),
          MyCustomText(
            textAlign: TextAlign.left,
            text: video.title,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
