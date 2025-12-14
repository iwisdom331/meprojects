import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trademore_app/Screens/drawer.dart';
import 'package:trademore_app/providers/theme_provider.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/lfc_logo.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';
import 'package:trademore_app/widgets.dart/mytextfield.dart';

class Announcement extends ConsumerStatefulWidget {
  const Announcement({super.key});

  @override
  ConsumerState<Announcement> createState() => _AnnouncementState();
}

class _AnnouncementState extends ConsumerState<Announcement>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final _stringKey = GlobalKey<FormState>();
  final _enteredDataController = TextEditingController();
  var _enteredData = '';
  bool isDrawerVisible = false;

  void _showDrawerVisiblility() {
    setState(() {
      isDrawerVisible = !isDrawerVisible;
    });
  }

  // void _handleSubmit(String text) {
  //   setState(() {
  //     _enteredData = text;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      floatingActionButton: isDrawerVisible
          ? FloatingActionButton(
              backgroundColor: const Color(0xffED3237),
              splashColor: Colors.grey.withOpacity(.3),
              onPressed: () {
                _scaffoldKey.currentState?.openDrawer();
              },
              tooltip: 'Open Drawer',
              child: const Icon(Icons.menu),
            )
          : null,
      drawer: const MainDrawer(),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: GestureDetector(
          onTap: _showDrawerVisiblility,
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: Helper.getHeight(60, context),
                    width: 249,
                    margin: const EdgeInsets.only(top: 176, left: 34),
                    padding: EdgeInsets.zero,
                    child: const MyCustomText(
                      text: 'Announcements',
                      fontSize: 32,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.only(top: 56),
                    margin: const EdgeInsets.only(right: 107, left: 9),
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
                  Container(
                    alignment: Alignment.topRight,
                    margin: const EdgeInsets.only(left: 233),
                    height: Helper.getHeight(336.1, context),
                    width: Helper.getWidth(306.07, context),
                    child: Image.asset(
                      'assets/image/dove_image.png',
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    child: Container(
                      margin: const EdgeInsets.only(left: 29),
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
                ],
              ),
              SizedBox(
                height: Helper.getHeight(42, context),
              ),
              Container(
                height: 146,
                width: Helper.getWidth(357, context),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          offset: const Offset(0, 8),
                          spreadRadius: 0,
                          blurRadius: 8,
                          color: const Color(0xff8163D6).withOpacity(.15)),
                    ]),
                margin: const EdgeInsets.symmetric(horizontal: 28.5),
                child: Row(children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 26, left: 15),
                          child: MyCustomText(
                              text: 'What is New in Church?',
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff4A4A4A)),
                        ),
                        SizedBox(
                          height: Helper.getHeight(13, context),
                        ),
                        Container(
                          padding: const EdgeInsets.only(
                            left: 15,
                          ),
                          child: const MyCustomText(
                            text:
                                'Get to know what is new in this Announcement Session of the App',
                            fontSize: 13,
                            fontWeight: FontWeight.w300,
                            color: Color(0xff4A4A4A),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 154,
                    width: 88.17,
                    padding: const EdgeInsets.only(top: 14),
                    margin: const EdgeInsets.only(right: 18),
                    child: const Align(
                      alignment: Alignment.centerRight,
                      child: Image(
                          image: AssetImage('assets/image/girl_praying.png'),
                          fit: BoxFit.cover),
                    ),
                  )
                ]),
              ),
              SizedBox(height: Helper.getHeight(32, context)),
              Wrap(
                spacing: 25.0,
                runSpacing: 25.0,
                direction: Axis.horizontal,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 116,
                      width: Helper.getWidth(170, context),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 8),
                              blurRadius: 8,
                              spreadRadius: 0,
                              color: const Color(0xff8163D6).withOpacity(.15),
                            ),
                          ]),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 18),
                                height: 44,
                                width: 44,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      offset: const Offset(0, 4),
                                      blurRadius: 8,
                                      spreadRadius: 0,
                                      color: const Color(0xff8163D6)
                                          .withOpacity(.25),
                                    ),
                                  ],
                                ),
                                child: Image.asset('assets/image/icon1.png'),
                              )
                            ],
                          ),
                          SizedBox(
                            height: Helper.getHeight(14, context),
                          ),
                          const Center(
                            child: MyText(
                              text: 'Church Service',
                              fontSize: 13,
                              color: Color(0xff4A4A4A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 116,
                      width: Helper.getWidth(170, context),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 8),
                              blurRadius: 8,
                              spreadRadius: 0,
                              color: const Color(0xff8163D6).withOpacity(.15),
                            ),
                          ]),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 18),
                                height: 44,
                                width: 44,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      offset: const Offset(0, 4),
                                      blurRadius: 8,
                                      spreadRadius: 0,
                                      color: const Color(0xff8163D6)
                                          .withOpacity(.25),
                                    ),
                                  ],
                                ),
                                child: Image.asset('assets/image/icon2.png'),
                              )
                            ],
                          ),
                          SizedBox(
                            height: Helper.getHeight(14, context),
                          ),
                          const Center(
                            child: MyText(
                              text: 'Online Prayer',
                              fontSize: 13,
                              color: Color(0xff4A4A4A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 116,
                      width: Helper.getWidth(170, context),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 8),
                              blurRadius: 8,
                              spreadRadius: 0,
                              color: const Color(0xff8163D6).withOpacity(.15),
                            ),
                          ]),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 18),
                                height: 44,
                                width: 44,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      offset: const Offset(0, 4),
                                      blurRadius: 8,
                                      spreadRadius: 0,
                                      color: const Color(0xff8163D6)
                                          .withOpacity(.25),
                                    ),
                                  ],
                                ),
                                child: Image.asset('assets/image/icon3.png'),
                              )
                            ],
                          ),
                          SizedBox(
                            height: Helper.getHeight(14, context),
                          ),
                          const Center(
                            child: MyText(
                              text: 'Home Cell Fellowship',
                              fontSize: 13,
                              color: Color(0xff4A4A4A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 116,
                      width: Helper.getWidth(170, context),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 8),
                              blurRadius: 8,
                              spreadRadius: 0,
                              color: const Color(0xff8163D6).withOpacity(.15),
                            ),
                          ]),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 18),
                                height: 44,
                                width: 44,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      offset: const Offset(0, 4),
                                      blurRadius: 8,
                                      spreadRadius: 0,
                                      color: const Color(0xff8163D6)
                                          .withOpacity(.25),
                                    ),
                                  ],
                                ),
                                child: Image.asset('assets/image/icon4.png'),
                              )
                            ],
                          ),
                          SizedBox(
                            height: Helper.getHeight(14, context),
                          ),
                          const Center(
                            child: MyText(
                              text: 'Join Us Online',
                              fontSize: 13,
                              color: Color(0xff4A4A4A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 116,
                      width: Helper.getWidth(170, context),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 8),
                              blurRadius: 8,
                              spreadRadius: 0,
                              color: const Color(0xff8163D6).withOpacity(.15),
                            ),
                          ]),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 18),
                                height: 44,
                                width: 44,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      offset: const Offset(0, 4),
                                      blurRadius: 8,
                                      spreadRadius: 0,
                                      color: const Color(0xff8163D6)
                                          .withOpacity(.25),
                                    ),
                                  ],
                                ),
                                child: Image.asset('assets/image/icon5.png'),
                              )
                            ],
                          ),
                          SizedBox(
                            height: Helper.getHeight(14, context),
                          ),
                          const Center(
                            child: MyText(
                              text: 'Teens Church',
                              fontSize: 13,
                              color: Color(0xff4A4A4A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 116,
                      width: Helper.getWidth(170, context),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 8),
                              blurRadius: 8,
                              spreadRadius: 0,
                              color: const Color(0xff8163D6).withOpacity(.15),
                            ),
                          ]),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 18),
                                height: 44,
                                width: 44,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      offset: const Offset(0, 4),
                                      blurRadius: 8,
                                      spreadRadius: 0,
                                      color: const Color(0xff8163D6)
                                          .withOpacity(.25),
                                    ),
                                  ],
                                ),
                                child: Image.asset('assets/image/icon6.png'),
                              )
                            ],
                          ),
                          SizedBox(
                            height: Helper.getHeight(14, context),
                          ),
                          const Center(
                            child: MyText(
                              text: 'Testimony Stand',
                              fontSize: 13,
                              color: Color(0xff4A4A4A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: Helper.getHeight(12, context)),
            ],
          ),
        ),
      ),
    );
  }
}
