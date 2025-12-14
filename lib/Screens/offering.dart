import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trademore_app/Screens/drawer.dart';
import 'package:trademore_app/providers/theme_provider.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/lfc_logo.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';
import 'package:trademore_app/widgets.dart/offering_placard.dart';

class OfferingAndTithe extends ConsumerStatefulWidget {
  const OfferingAndTithe({super.key});

  @override
  ConsumerState<OfferingAndTithe> createState() => _OfferingAndTitheState();
}

class _OfferingAndTitheState extends ConsumerState<OfferingAndTithe> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isDrawerVisible = false;

  void copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$text copied to clipboard'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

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
      body: GestureDetector(
        onTap: _showDrawerVisibility,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 268),
                    padding: const EdgeInsets.only(top: 32),
                    child: LfcLogo(
                      imagePath: 'assets/image/lfclogo (1).png',
                      onTap: () {
                        ref.read(themeProvider.notifier).toggleTheme();
                      },
                    ),
                  )
                ],
              ),
              SizedBox(
                height: Helper.getHeight(42, context),
              ),
              const MyCustomText(
                text: 'Tithe and offering Kingdom investment',
                fontSize: 24,
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              GestureDetector(
                onLongPress: () {
                  copyToClipboard(context, 'Offering Account Number');
                },
                child: const OfferingCard(
                    title: 'Offering',
                    accountNumber: 'accountNumber1',
                    accountName: 'accountName1',
                    bankName: 'bankName1'),
              ),
              const SizedBox(height: 30),
              GestureDetector(
                onLongPress: () {
                  copyToClipboard(context, 'Shiloh Sacrifice Account Number');
                },
                child: const OfferingCard(
                    title: 'Shiloh Sacrifice',
                    accountNumber: 'accountNumber2',
                    accountName: 'accountName2',
                    bankName: 'bankName2'),
              ),
              const SizedBox(height: 30),
              GestureDetector(
                onLongPress: () {
                  copyToClipboard(context, 'Transport Seed Account Number');
                },
                child: const OfferingCard(
                    title: 'Transport Seed',
                    accountNumber: 'accountNumber3',
                    accountName: 'accountName3',
                    bankName: 'bankName3'),
              ),
              const SizedBox(height: 30),
              GestureDetector(
                onLongPress: () {
                  copyToClipboard(context, 'Other Donations Account Number');
                },
                child: const OfferingCard(
                    title: 'Other Donations',
                    accountNumber: 'accountNumber4',
                    accountName: 'accountName4',
                    bankName: 'bankName4'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
