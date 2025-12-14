import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:trademore_app/Screens/drawer.dart';
import 'package:trademore_app/data/book_data.dart';
import 'package:trademore_app/providers/theme_provider.dart';
import 'package:trademore_app/widgets.dart/book_thumbnail.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/lfc_logo.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';
import 'package:trademore_app/widgets.dart/mytextfield.dart';

class BookOfTheMonth extends ConsumerStatefulWidget {
  const BookOfTheMonth({super.key});

  @override
  ConsumerState<BookOfTheMonth> createState() => _BookOfTheMonthState();
}

class _BookOfTheMonthState extends ConsumerState<BookOfTheMonth> {
  bool isDrawerVisible = false;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final _stringKey = GlobalKey<FormState>();
  final _enteredDataController = TextEditingController();

  Future<File> downloadPdfFromInternet(String url) async {
    Directory tempDir = await getTemporaryDirectory();
    File tempFile = File('${tempDir.path}/downloaded_file.pdf');

    http.Response response = await http.get(Uri.parse(url));
    await tempFile.writeAsBytes(response.bodyBytes, flush: true);

    return tempFile;
  }

  void openPdf(String url) {
    downloadPdfFromInternet(url).then((file) {
      OpenFile.open(file.path);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xffED3237),
        splashColor: Colors.grey.withOpacity(.3),
        onPressed: () {
          _scaffoldKey.currentState?.openDrawer();
        },
        tooltip: 'Open Drawer',
        child: const Icon(Icons.menu),
      ),
      drawer: const MainDrawer(),
      body: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            child: Container(
              height: Helper.getHeight(60, context),
              width: 249,
              padding: EdgeInsets.zero,
              margin: const EdgeInsets.only(top: 102),
              child: const Center(
                child: MyCustomText(
                  text: 'Books Of The Month',
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            child: Container(
              margin: const EdgeInsets.only(left: 29, top: 149),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                      offset: const Offset(0, 8),
                      spreadRadius: 0,
                      blurRadius: 8,
                      color: const Color(0xff8163D6).withOpacity(.15)),
                ],
              ),
              child: MyTextField(
                key: _stringKey,
                controller: _enteredDataController,
                hinttext: 'Search',
                keyboardType: TextInputType.text,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.only(top: 47),
            margin: const EdgeInsets.only(left: 24),
            alignment: Alignment.topLeft,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
            ),
            child: LfcLogo(
              imagePath: 'assets/image/lfclogo (1).png',
              onTap: () {
                ref.read(themeProvider.notifier).toggleTheme();
              },
            ),
          ),
          Positioned(
            top: 219,
            left: 0,
            right: 0,
            bottom: 0,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                runSpacing: 26.0,
                children: bookOfMonth.map((book) {
                  return GestureDetector(
                    onTap: () {
                      openPdf(book.pdfUrl);
                    },
                    child: BookThumbnails(
                      imagePath: book.imagePath,
                      book: book.title,
                      author: book.author,
                      pdfUrl: book.pdfUrl,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
