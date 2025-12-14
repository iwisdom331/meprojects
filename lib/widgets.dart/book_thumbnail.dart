import 'package:flutter/material.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';

class BookThumbnails extends StatefulWidget {
  final String imagePath;
  final String book;
  final String author;
  final String pdfUrl;

  const BookThumbnails(
      {super.key,
      required this.imagePath,
      required this.book,
      required this.author,
      required this.pdfUrl});

  @override
  State<BookThumbnails> createState() => _BookThumbnailsState();
}

class _BookThumbnailsState extends State<BookThumbnails> {
  bool isSelected = true;

  void _selected() {
    setState(() {
      isSelected = !isSelected;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Helper.getWidth(170, context),
      height: Helper.getHeight(220, context),
      margin: const EdgeInsets.only(left: 24),
      padding: EdgeInsets.zero,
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
              width: Helper.getWidth(170, context),
              height: Helper.getHeight(220, context),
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
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyCustomText(
                      textAlign: TextAlign.left,
                      text: widget.book,
                      fontSize: 11,
                      color: Colors.black,
                      fontWeight: FontWeight.w500),
                  MyText(
                    text: widget.author,
                    fontSize: 6,
                    color: Colors.black,
                    fontWeight: FontWeight.w200,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
