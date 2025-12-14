import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:trademore_app/Message_cards/audiomessage.dart';
import 'package:trademore_app/Message_cards/videomessage.dart';
import 'package:trademore_app/Screens/announcements.dart';
import 'package:trademore_app/Screens/drawer.dart';
import 'package:trademore_app/Screens/video_messages.dart';
import 'package:trademore_app/Screens/video_player.dart';
import 'package:trademore_app/data/audio.dart';
import 'package:trademore_app/data/video_data.dart';
import 'package:trademore_app/providers/scripture_getter.dart';
import 'package:trademore_app/providers/theme_provider.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/lfc_logo.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final CarouselController _carouselController = CarouselController();
  int _currentIndex = 0;
  String selectedButton = '';

  String _verse = '';
  String _reference = '';
  List<String> _uploadedImageUrls = [];
  bool _isLoading = true;

  final List<String> imgList = [
    'assets/image/church-interior-neat-bible 1.png',
  ];

  @override
  void initState() {
    super.initState();
    _loadPassage();
    _uploadAndRetrieveImages();
  }

  Future<void> _loadPassage() async {
    try {
      final passageData = await fetchDailyBibleVerse();
      setState(() {
        _reference = passageData['reference'] ?? 'Reference not available';
        _verse = passageData['text'] ?? 'Verse not available';
      });
    } catch (e) {
      setState(() {
        _reference = 'Error fetching verse';
        _verse = 'Please check your internet connection.';
      });
    }
  }

  void _launchURL(String url) async {
    final Uri _url = Uri.parse(url);
    if (await canLaunchUrl(_url)) {
      await launchUrl(_url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

  _launchStatus(BuildContext context, AsyncSnapshot<void> snapshot) {
    if (snapshot.hasError) {
      return Text('Error: ${snapshot.error}');
    } else {
      return const Text('');
    }
  }

  Future<void> _uploadAndRetrieveImages() async {
    List<String> uploadedUrls = [];

    try {
      if (imgList.isEmpty) {
        print('Image list is empty.');
        return;
      }

      for (String imgPath in imgList) {
        try {
          ByteData byteData = await rootBundle.load(imgPath);
          Uint8List imageData = byteData.buffer.asUint8List();

          final digest = sha256.convert(imageData);
          final imageHash = digest.toString();

          DocumentSnapshot doc = await FirebaseFirestore.instance
              .collection('pictures')
              .doc(imageHash)
              .get();

          if (doc.exists) {
            print('Image already exists in Firestore: $imageHash');
            uploadedUrls.add(doc['url']);
            continue;
          }

          String fileName = imageHash;
          Reference ref =
              FirebaseStorage.instance.ref().child('images/$fileName');

          await ref.putData(imageData);

          String downloadUrl = await ref.getDownloadURL();

          uploadedUrls.add(downloadUrl);

          await FirebaseFirestore.instance
              .collection('pictures')
              .doc(imageHash)
              .set({
            'url': downloadUrl,
            'uploadedAt': Timestamp.now(),
          });
        } catch (e) {
          print('Error processing image $imgPath: $e');
        }
      }
    } catch (e) {
      print('Error uploading images: $e');
    }

    setState(() {
      _uploadedImageUrls = uploadedUrls;
      _isLoading = false;
    });
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          key: _scaffoldKey,
          appBar: AppBar(
            leading: Padding(
              padding: const EdgeInsets.only(left: 13),
              child: IconButton(
                  onPressed: () {
                    _scaffoldKey.currentState!.openDrawer();
                  },
                  icon: Icon(Icons.menu)),
            ),
            backgroundColor: const Color(0xffED3237),
            toolbarHeight: Helper.getHeight(42, context),
          ),
          drawer: const MainDrawer(),
          body: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                Stack(
                  children: [
                    Positioned(
                      child: Container(
                          padding: const EdgeInsets.only(left: 236, top: 16),
                          margin: const EdgeInsets.only(
                            right: 3,
                          ),
                          alignment: Alignment.centerRight,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: LfcLogo(
                            imagePath: 'assets/image/lfclogo (1).png',
                            onTap: () {
                              ref.read(themeProvider.notifier).toggleTheme();
                            },
                          )),
                    ),
                  ],
                ),
                SizedBox(
                  height: Helper.getHeight(9, context),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  alignment: Alignment.topLeft,
                  child: const MyCustomText(
                    text: 'Home',
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(
                  height: Helper.getHeight(20, context),
                ),
                _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : CarouselSlider.builder(
                        carouselController: _carouselController,
                        options: CarouselOptions(
                          autoPlay: true,
                          enlargeCenterPage: true,
                          onPageChanged: (index, reason) {
                            setState(() {
                              _currentIndex = index;
                            });
                          },
                          viewportFraction: 1.0,
                        ),
                        itemCount: _uploadedImageUrls.length,
                        itemBuilder:
                            (BuildContext context, int index, int realIndex) {
                          return Stack(
                            children: [
                              Container(
                                padding: const EdgeInsets.only(
                                  left: 2,
                                ),
                                width: Helper.getWidth(392, context),
                                height: 245,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(13),
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.black.withOpacity(0),
                                      Colors.black.withOpacity(.75),
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 4,
                                      spreadRadius: 0,
                                      offset: const Offset(0, 4),
                                      color: const Color(0xff000000)
                                          .withOpacity(.25),
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 11),
                                  child: Container(
                                    width: Helper.getWidth(392, context),
                                    height: 245,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(13),
                                      child: Image.network(
                                        _uploadedImageUrls[index],
                                        fit: BoxFit.cover,
                                        loadingBuilder:
                                            (context, child, progress) {
                                          return progress == null
                                              ? child
                                              : const Center(
                                                  child:
                                                      CircularProgressIndicator());
                                        },
                                        errorBuilder:
                                            (context, child, stackTrace) {
                                          return const Center(
                                              child: MyText(
                                            text: 'Failed to load image',
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ));
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                left: 29,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      alignment: Alignment.center,
                                      height: 24,
                                      width: 52,
                                      decoration: BoxDecoration(
                                        color: const Color(0xffED3237),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const MyText(
                                        text: 'Latest',
                                        fontSize: 13,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(
                                      height: Helper.getHeight(9, context),
                                    ),
                                    const MyText(
                                      text: 'Raise Hand For Church…',
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                    SizedBox(
                                      height: Helper.getHeight(6, context),
                                    ),
                                    SmoothPageIndicator(
                                      controller: PageController(
                                          initialPage: _currentIndex),
                                      count: _uploadedImageUrls.length,
                                      effect: const ExpandingDotsEffect(
                                        dotHeight: 4,
                                        dotWidth: 4,
                                        dotColor: Colors.white,
                                        activeDotColor: Color(0xffED3237),
                                        radius: 14,
                                      ),
                                      onDotClicked: (index) {
                                        _carouselController
                                            .animateToPage(index);
                                      },
                                    ),
                                    SizedBox(
                                      height: Helper.getHeight(15, context),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                SizedBox(
                  height: Helper.getHeight(9, context),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 27),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        const MyText(
                          text: 'Watch Sunday and Wednesdays Services',
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(
                          width: Helper.getWidth(9, context),
                        ),
                        InkWell(
                          onTap: () => _launchURL(
                              'https://www.youtube.com/user/realmadridcf'),
                          child: SizedBox(
                            width: 42,
                            height: 42,
                            child: Image.asset(
                                'assets/image/simple-icons_facebooklive.png'),
                          ),
                        ),
                        SizedBox(width: Helper.getWidth(10, context)),
                        InkWell(
                          onTap: () => _launchURL(
                              'https://www.youtube.com/@LiverpoolFC'),
                          child: Container(
                            padding: const EdgeInsets.only(right: 14),
                            width: Helper.getWidth(72, context),
                            height: Helper.getHeight(16, context),
                            child: const MyText(
                                text: 'YouTube',
                                fontSize: 10,
                                color: Color(0xffED3237),
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: Helper.getHeight(5, context),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 23),
                  height: 4,
                  width: Helper.getWidth(369, context),
                  decoration: const BoxDecoration(color: Color(0xffDBDBDB)),
                ),
                SizedBox(
                  height: Helper.getHeight(16, context),
                ),
                SizedBox(
                  height: 27,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.only(right: 32),
                    children: [
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          setState(() {
                            selectedButton = 'video';
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(left: 27),
                          height: 25,
                          width: Helper.getWidth(93, context),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: selectedButton == 'video'
                                  ? Colors.transparent
                                  : const Color(0xffDBDBDB),
                            ),
                            color: selectedButton == 'video'
                                ? const Color(0xffED3237)
                                : Colors.transparent,
                          ),
                          child: Center(
                            child: MyText(
                              text: 'Video messages',
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: selectedButton == 'video'
                                  ? Colors.white
                                  : const Color(0xff989898),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: Helper.getWidth(6, context),
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          setState(() {
                            selectedButton = 'audio';
                          });
                        },
                        child: Container(
                          height: 25,
                          padding: EdgeInsets.only(left: 4, right: 2),
                          width: Helper.getWidth(97, context),
                          decoration: BoxDecoration(
                            color: selectedButton == 'audio'
                                ? const Color(0xffED3237)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: selectedButton == 'audio'
                                  ? Colors.transparent
                                  : const Color(0xffDBDBDB),
                            ),
                          ),
                          child: Center(
                            child: MyText(
                              text: 'Audio messages',
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: selectedButton == 'audio'
                                  ? Colors.white
                                  : const Color(0xff989898),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: Helper.getWidth(10, context),
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          setState(() {
                            selectedButton = 'announcements';
                          });
                        },
                        child: Container(
                          height: 25,
                          width: Helper.getWidth(121, context),
                          decoration: BoxDecoration(
                            color: selectedButton == 'announcements'
                                ? const Color(0xffED3237)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: selectedButton == 'announcements'
                                  ? Colors.transparent
                                  : const Color(0xffDBDBDB),
                            ),
                          ),
                          child: Center(
                            child: MyText(
                              text: 'Announcements',
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: selectedButton == 'announcements'
                                  ? Colors.white
                                  : const Color(0xff989898),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: Helper.getWidth(9, context),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (selectedButton == 'video') {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (ctx) => const VideoPlayer()));
                          }
                          if (selectedButton == 'audio') {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (ctx) => const Announcement()));
                          }
                        },
                        child: Container(
                          height: 25,
                          alignment: Alignment.center,
                          child: const MyText(
                            color: Color(0xffED3237),
                            text: 'View All',
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: Helper.getHeight(24, context),
                ),
                if (selectedButton == 'video')
                  SizedBox(
                    height: 190,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: videoMessages.length,
                      itemBuilder: (context, index) {
                        final video = videoMessages[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (ctx) => VideoPlayerScreen(
                                  title: video.title,
                                  videoUrl: video.url,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.only(left: 20),
                            height: Helper.getHeight(180.2, context),
                            width: Helper.getWidth(150, context),
                            child: VideoMessageCard(video: video),
                          ),
                        );
                      },
                    ),
                  ),
                if (selectedButton == 'audio')
                  SizedBox(
                    height: 190,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: audioMessages.length,
                      itemBuilder: (context, index) {
                        final audio = audioMessages[index];
                        return Container(
                          padding: const EdgeInsets.only(left: 20),
                          height: Helper.getHeight(180.2, context),
                          width: Helper.getWidth(150, context),
                          child: AudioMessageCard(audio: audio),
                        );
                      },
                    ),
                  ),
                SizedBox(
                  height: Helper.getHeight(28, context),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 23),
                  height: 4,
                  width: Helper.getWidth(369, context),
                  decoration: const BoxDecoration(color: Color(0xffDBDBDB)),
                ),
                SizedBox(
                  height: Helper.getHeight(18, context),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 21),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: MyCustomText(
                      text: 'Daily Scripture',
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(
                  height: Helper.getHeight(6, context),
                ),
                Stack(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 100,
                          width: Helper.getWidth(369, context),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: const DecorationImage(
                              image:
                                  AssetImage('assets/image/blue_container.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 20, right: 52, top: 17),
                                  child: MyCustomText(
                                    text: _verse,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              // const Spacer(),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 52),
                                  child: MyCustomText(
                                    text: _reference,
                                    fontSize: 10,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    // Positioned(
                    //   child: Container(
                    //     margin: const EdgeInsets.only(left: 167, bottom: 10.67),
                    //     height: 27.3,
                    //     width: 35,
                    //     decoration: const BoxDecoration(),
                    //     child: Image.asset(
                    //       'assets/image/Group.png',
                    //       fit: BoxFit.cover,
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
                SizedBox(
                  height: Helper.getHeight(41, context),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
