import 'package:flutter/material.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';

class VideoThumbnails extends StatefulWidget {
  final String imagePath;
  final String title;

  const VideoThumbnails(
      {super.key, required this.imagePath, required this.title});

  @override
  State<VideoThumbnails> createState() => _VideoThumbnailsState();
}

class _VideoThumbnailsState extends State<VideoThumbnails> {
  bool isSelected = true;

  void _selected() {
    setState(() {
      isSelected = !isSelected;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 329,
      height: Helper.getHeight(208, context),
      margin: const EdgeInsets.symmetric(horizontal: 21),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: const Color(0xff8163D6).withOpacity(.15),
                offset: const Offset(0, 8),
                blurRadius: 8,
                spreadRadius: 0)
          ]),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              widget.imagePath,
              width: 329,
              height: 208,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  )),
              padding:
                  const EdgeInsets.symmetric(horizontal: 42.5, vertical: 21),
              child: MyCustomText(
                  textAlign: TextAlign.left,
                  text: widget.title,
                  fontSize: 14,
                  color: Colors.black,
                  fontWeight: FontWeight.w500),
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 1),
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xffFBA487).withOpacity(.5),
                      blurRadius: 8,
                      spreadRadius: 0,
                      offset: const Offset(0, 0),
                    )
                  ]),
              child: Center(
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    isSelected
                        ? Icons.bookmark_border_outlined
                        : Icons.bookmark,
                    color: const Color(0xffED3237),
                  ),
                  onPressed: _selected,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
