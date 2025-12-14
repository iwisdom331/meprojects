import 'package:flutter/material.dart';
import 'package:trademore_app/Screens/announcements.dart';
import 'package:trademore_app/Screens/audio_screen.dart';
import 'package:trademore_app/Screens/book_of_month.dart';
import 'package:trademore_app/Screens/home.dart';
import 'package:trademore_app/Screens/offering.dart';
import 'package:trademore_app/Screens/testimonies.dart';
import 'package:trademore_app/Screens/video_messages.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';

class MainDrawer extends StatefulWidget {
  final bool? isOpen;
  final VoidCallback? onClose;

  const MainDrawer({
    super.key,
    this.isOpen,
    this.onClose,
  });

  @override
  State<MainDrawer> createState() => _MainDrawerState();
}

class _MainDrawerState extends State<MainDrawer> {
  int _selectedIndex = 0;

  void onTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Switch navigation based on selected index
    switch (index) {
      case 0:
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (ctx) => const HomeScreen()));
        break;
      case 1:
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (ctx) => const Announcement()));
        break;
      case 2:
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (ctx) => const VideoPlayer()));
        break;
      case 3:
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (ctx) => const BookOfTheMonth()));
        break;
      case 4:
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (ctx) => const AudioMessageScreen()));
        break;
      case 5:
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (ctx) => const OfferingAndTithe()));
        break;
      case 6:
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (ctx) => const TestimonyScreen()));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      backgroundColor: Theme.of(context).drawerTheme.backgroundColor,
      child: ListView(
        children: [
          _buildDrawerItem(0, 'Home', Icons.home),
          _buildDrawerItem(1, 'Announcements', Icons.announcement),
          _buildDrawerItem(2, 'Video Messages', Icons.video_library),
          _buildDrawerItem(3, 'Book Of The Month', Icons.book),
          _buildDrawerItem(4, 'Audio Messages', Icons.audiotrack),
          _buildDrawerItem(5, 'Offering and Tithe', Icons.monetization_on),
          _buildDrawerItem(6, 'Testimonies', Icons.thumb_up),
        ],
      ),
    );
  }

  ListTile _buildDrawerItem(int index, String title, IconData icon) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 30),
      titleAlignment: ListTileTitleAlignment.center,
      selected: _selectedIndex == index,
      selectedColor: const Color(0xffED3237),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon,
              color: _selectedIndex == index ? Colors.red : Colors.black),
          const SizedBox(width: 10),
          MyText(
            textAlign: TextAlign.center,
            text: title,
            fontSize: 18,
          ),
        ],
      ),
      onTap: () => onTapped(index),
    );
  }
}
