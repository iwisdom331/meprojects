import 'package:flutter/material.dart';
import 'package:trademore_app/model/grid_item.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';

class GridItemWidget extends StatelessWidget {
  final GridItemModel item;
  const GridItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      splashColor: Colors.grey.withOpacity(.25),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: Helper.getWidth(170, context),
        height: 116,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                blurRadius: 8,
                spreadRadius: 0,
                offset: const Offset(0, 8),
                color: const Color(0xff8163d6).withOpacity(.15),
              )
            ]),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(boxShadow: [
                    BoxShadow(
                      blurRadius: 8,
                      spreadRadius: 0,
                      offset: const Offset(0, 4),
                      color: const Color(0xff8163d6).withOpacity(.25),
                    )
                  ], shape: BoxShape.circle),
                  child: Image.asset(item.iconPath),
                )
              ],
            ),
            SizedBox(
              height: Helper.getHeight(14, context),
            ),
            MyText(
                text: item.title,
                fontSize: 13,
                color: const Color(0xff4A4A4A),
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
