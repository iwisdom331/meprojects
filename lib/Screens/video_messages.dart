import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trademore_app/Screens/drawer.dart';
import 'package:trademore_app/Screens/video_player.dart';
import 'package:trademore_app/data/video_data.dart';
import 'package:trademore_app/model/messages.dart';
import 'package:trademore_app/providers/theme_provider.dart';
import 'package:trademore_app/providers/video.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/lfc_logo.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';
import 'package:trademore_app/widgets.dart/mytextfield.dart';
import 'package:trademore_app/widgets.dart/video_thumbnails.dart';

class VideoPlayer extends ConsumerStatefulWidget {
  const VideoPlayer({super.key});

  @override
  ConsumerState<VideoPlayer> createState() => _VideoPlayerState();
}

class _VideoPlayerState extends ConsumerState<VideoPlayer> {
  final _stringKey = GlobalKey<FormState>();
  final _enteredDataController = TextEditingController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  List<VideoMessage> updatedVideoMessages = List.from(videoMessages);

  @override
  void initState() {
    super.initState();
    _uploadInitialVideoMessages();
  }

  void updateVideoMessage(String value) {
    setState(() {
      updatedVideoMessages = videoMessages
          .where((element) =>
              element.title.toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  Future<void> _uploadInitialVideoMessages() async {
    final firestoreService = ref.read(firestoreServiceProvider);

    await firestoreService
        .addVideoMessages(videoMessages.cast<VideoMessages>());
  }

  @override
  Widget build(BuildContext context) {
    final videoMessagesAsyncValue = ref.watch(videoMessagesProvider);

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 13),
          child: IconButton(
              onPressed: () {
                _scaffoldKey.currentState!.openDrawer();
              },
              icon: const Icon(Icons.menu)),
        ),
        toolbarHeight: Helper.getHeight(42, context),
      ),
      drawer: Container(
        margin: const EdgeInsets.only(right: 26),
        child: const MainDrawer(),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Stack(
              children: [
                Stack(
                  children: [
                    Positioned(
                      child: Container(
                          padding: const EdgeInsets.only(left: 236),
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
                Container(
                  alignment: Alignment.bottomCenter,
                  margin: const EdgeInsets.only(top: 49),
                  padding: EdgeInsets.zero,
                  child: const Center(
                    child: MyCustomText(
                      text: 'Video messages',
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 27.0),
              child: Container(
                padding: EdgeInsets.zero,
                margin: const EdgeInsets.only(top: 27),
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
                child: Center(
                  child: MyTextField(
                    key: _stringKey,
                    controller: _enteredDataController,
                    hinttext: 'Search..',
                    keyboardType: TextInputType.text,
                    onChanged: (value) => updateVideoMessage(value),
                  ),
                ),
              ),
            ),
            SizedBox(height: Helper.getHeight(43, context)),
            videoMessagesAsyncValue.when(
              data: (updatedVideoMessages) {
                return Column(
                  children: updatedVideoMessages.map((videoMessages) {
                    return Column(
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (ctx) => VideoPlayerScreen(
                                  videoUrl: videoMessages.url,
                                  title: videoMessages.title,
                                ),
                              ),
                            );
                          },
                          child: VideoThumbnails(
                            imagePath: videoMessages.thumbnailPath,
                            title: videoMessages.title,
                          ),
                        ),
                        SizedBox(height: Helper.getHeight(36, context)),
                      ],
                    );
                  }).toList(),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, stack) => Center(child: Text('Error: $e')),
            )
          ],
        ),
      ),
    );
  }
}
