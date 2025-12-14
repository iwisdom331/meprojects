import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trademore_app/Screens/drawer.dart';
import 'package:trademore_app/providers/theme_provider.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/lfc_logo.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';

class TestimonyScreen extends ConsumerStatefulWidget {
  const TestimonyScreen({super.key});

  @override
  ConsumerState<TestimonyScreen> createState() => _TestimonyScreenState();
}

class _TestimonyScreenState extends ConsumerState<TestimonyScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isDrawerVisible = false;

  void _showDrawerVisibility() {
    setState(() {
      isDrawerVisible = !isDrawerVisible;
    });
  }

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
      drawerEnableOpenDragGesture: true,
      drawer: const MainDrawer(),
      body: InkWell(
        splashColor: Colors.transparent,
        borderRadius: BorderRadius.circular(12.0),
        onTap: _showDrawerVisibility,
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 277, top: 15),
                  child: LfcLogo(
                    imagePath: 'assets/image/lfclogo (1).png',
                    onTap: () {
                      ref.read(themeProvider.notifier).toggleTheme();
                    },
                  ),
                ),
                Positioned(
                  // bottom: 10,
                  // right: 0,
                  // left: -10,
                  child: Container(
                    alignment: Alignment.topCenter,
                    margin: const EdgeInsets.only(top: 74),
                    child: const MyCustomText(
                      text: 'Testimonies',
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: Helper.getHeight(10, context),
            )
          ],
        ),
      ),
    );
  }
}
