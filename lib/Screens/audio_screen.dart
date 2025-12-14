// ignore_for_file: prefer_final_fields

import 'package:audioplayers/audioplayers.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:trademore_app/Screens/drawer.dart';
import 'package:trademore_app/data/audio.dart';
import 'package:trademore_app/model/messages.dart';
import 'package:trademore_app/providers/theme_provider.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/lfc_logo.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';
import 'package:trademore_app/widgets.dart/mytextfield.dart';

class AudioMessageScreen extends ConsumerStatefulWidget {
  const AudioMessageScreen({super.key});

  @override
  ConsumerState<AudioMessageScreen> createState() => _AudioMessageScreenState();
}

class _AudioMessageScreenState extends ConsumerState<AudioMessageScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final AudioPlayer _audioPlayer = AudioPlayer();
  int? _currentPlayingIndex;
  final TextEditingController _enteredDataController = TextEditingController();
  bool isDrawerVisible = false;
  Duration _currentPosition = Duration.zero;
  Duration _audioDuration = Duration.zero;
  bool _isSliderBeingDragged = false;
  bool isSelected = true;
  Set<int> _bookmarkedIndexes = {};
  List<AudioMessage> updatedAudioMessages = List.from(audioMessages);

  void updateAudioMessage(String value) {
    setState(() {
      updatedAudioMessages = audioMessages
          .where((element) =>
              element.title.toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  void _selected(int index) {
    setState(() {
      if (_bookmarkedIndexes.contains(index)) {
        _bookmarkedIndexes.remove(index);
        _showSnackBar('Bookmark removed');
      } else {
        _bookmarkedIndexes.add(index);
        _showSnackBar('Audio bookmarked');
      }
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    _audioPlayer.onPositionChanged.listen((position) {
      if (!_isSliderBeingDragged) {
        setState(() {
          _currentPosition = position;
        });
      }
    });

    _audioPlayer.onDurationChanged.listen((duration) {
      setState(() {
        _audioDuration = duration;
      });
    });

    _audioPlayer.onPlayerComplete.listen((_) {
      setState(() {
        _currentPlayingIndex = null;
        _currentPosition = Duration.zero;
      });
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _enteredDataController.dispose();
    super.dispose();
  }

  void _playAudio(int index) async {
    final audioMessage = audioMessages[index];

    try {
      await _audioPlayer.play(UrlSource(audioMessage.url));
      setState(() {
        _currentPlayingIndex = index;
      });
    } catch (e) {
      print("Error playing audio: $e");
    }
  }

  void _showDownloadModal(int index) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 150,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const MyText(
                  text: 'Options',
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: const Icon(Icons.download),
                  title: const Text('Download'),
                  onTap: () {
                    Navigator.pop(context);
                    _downloadAudio(index);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.share),
                  title: const Text('Share'),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: Icon(
                    _bookmarkedIndexes.contains(index)
                        ? Icons.bookmark
                        : Icons.bookmark_border_outlined,
                    color: const Color(0xffED3237),
                  ),
                  title: const Text('Bookmark'),
                  onTap: () {
                    Navigator.pop(context);
                    _selected(index);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _pauseAudio() async {
    try {
      await _audioPlayer.pause();
      setState(() {
        _currentPlayingIndex = null;
      });
    } catch (e) {
      print("Error pausing audio: $e");
    }
  }

  void _downloadAudio(int index) async {
    final audioMessage = audioMessages[index];
    final String url = audioMessage.url;

    try {
      final directory = await getApplicationDocumentsDirectory();
      final savePath = '${directory.path}/${audioMessage.title}.mp3';

      Dio dio = Dio();
      await dio.download(url, savePath);
      print('Download completed: $savePath');
    } catch (e) {
      print('Error downloading audio: $e');
    }
  }

  void _showDrawerVisibility() {
    setState(() {
      isDrawerVisible = !isDrawerVisible;
    });
  }

  @override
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
      body: Column(
        children: [
          GestureDetector(
            onTap: _showDrawerVisibility,
            child: Stack(
              children: [
                Positioned(
                  child: Container(
                    padding: const EdgeInsets.only(top: 33),
                    margin: const EdgeInsets.only(right: 275),
                    alignment: Alignment.centerRight,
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
                ),
                Container(
                  alignment: Alignment.topCenter,
                  margin: const EdgeInsets.only(top: 80),
                  padding: EdgeInsets.zero,
                  child: const Center(
                    child: MyCustomText(
                      text: 'Audio Messages',
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 29, top: 122),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        offset: const Offset(0, 8),
                        spreadRadius: 0,
                        blurRadius: 8,
                        color: const Color(0xff8163D6).withOpacity(.15),
                      ),
                    ],
                  ),
                  child: MyTextField(
                    key: null,
                    controller: _enteredDataController,
                    hinttext: 'Search',
                    keyboardType: TextInputType.text,
                    onChanged: (value) => updateAudioMessage(value),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: Helper.getHeight(59, context)),
          Expanded(
            child: updatedAudioMessages.isEmpty
                ? const Center(
                    child: Text(
                      'No audio messages found',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: updatedAudioMessages.length,
                    itemBuilder: (context, index) {
                      final audioMessage = updatedAudioMessages[index];
                      final _isPlaying = _currentPlayingIndex == index;

                      return Padding(
                        padding: const EdgeInsets.all(22),
                        child: GestureDetector(
                          onLongPress: () {
                            _showDownloadModal(index);
                          },
                          child: Row(
                            children: [
                              CircleAvatar(
                                maxRadius: 29,
                                backgroundColor: Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer,
                                backgroundImage:
                                    AssetImage(audioMessage.thumbnailPath),
                              ),
                              SizedBox(width: Helper.getWidth(9, context)),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 150,
                                      child: MyText(
                                        overflow: TextOverflow.fade,
                                        text: audioMessage.title,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: Helper.getWidth(49, context)),
                              Container(
                                width: Helper.getWidth(53, context),
                                height: 51,
                                decoration: BoxDecoration(
                                  color: Theme.of(context)
                                      .drawerTheme
                                      .backgroundColor,
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(7.0),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      offset: const Offset(0, 4),
                                      blurRadius: 4,
                                      spreadRadius: 0,
                                      color: Colors.black.withOpacity(.25),
                                    ),
                                  ],
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    if (_isPlaying) {
                                      _pauseAudio();
                                    } else {
                                      _playAudio(index);
                                    }
                                  },
                                  child: AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 300),
                                    transitionBuilder: (Widget child,
                                        Animation<double> animation) {
                                      return ScaleTransition(
                                          scale: animation, child: child);
                                    },
                                    child: Image.asset(
                                      _isPlaying
                                          ? 'assets/image/pause_button.jpg'
                                          : 'assets/image/play_button.png',
                                      key: ValueKey<bool>(_isPlaying),
                                      width: 56,
                                      height: 40,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
