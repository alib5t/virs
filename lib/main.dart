// lib/main.dart

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const MyApp());
}

const Color orangeColor = Colors.orange;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          const Center(
            child: Text(
              "影片還是人",
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
              ),
            ),
          ),

          // Sol alt profil butonu
          Positioned(
            left: 20,
            bottom: 20,
            child: IconButton(
              iconSize: 40,
              color: orangeColor,
              icon: const Icon(Icons.person),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfilePage(),
                  ),
                );
              },
            ),
          ),

          // Sağ alt video butonu
          Positioned(
            right: 20,
            bottom: 20,
            child: IconButton(
              iconSize: 40,
              color: orangeColor,
              icon: const Icon(Icons.videocam),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const VideosPage(),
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

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
              color: Colors.white,
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),

            const Padding(
              padding: EdgeInsets.only(left: 20, top: 20),
              child: Text(
                "otistik",
                style: TextStyle(
                  color: orangeColor,
                  fontSize: 28,
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.only(left: 20, top: 10),
              child: Text(
                "öl ya",
                style: TextStyle(
                  color: orangeColor,
                  fontSize: 22,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VideosPage extends StatelessWidget {
  const VideosPage({super.key});

  Widget videoButton(
    BuildContext context,
    String text,
    String asset,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 10,
      ),
      child: SizedBox(
        width: double.infinity,
        height: 60,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            side: const BorderSide(
              color: orangeColor,
              width: 2,
            ),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => VideoPlayerPage(
                  videoPath: asset,
                ),
              ),
            );
          },
          child: Text(
            text,
            style: const TextStyle(
              color: orangeColor,
              fontSize: 20,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                color: Colors.white,
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),

            videoButton(
              context,
              "一定要看",
              "assets/videos/1.mp4",
            ),

            videoButton(
              context,
              "一定要看",
              "assets/videos/2.mp4",
            ),

            videoButton(
              context,
              "一定要看",
              "assets/videos/3.mp4",
            ),
          ],
        ),
      ),
    );
  }
}

class VideoPlayerPage extends StatefulWidget {
  final String videoPath;

  const VideoPlayerPage({
    super.key,
    required this.videoPath,
  });

  @override
  State<VideoPlayerPage> createState() =>
      _VideoPlayerPageState();
}

class _VideoPlayerPageState
    extends State<VideoPlayerPage> {

  late VideoPlayerController controller;

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset(
      widget.videoPath,
    )
      ..initialize().then((_) {
        setState(() {});
        controller.play();
      });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: controller.value.isInitialized
          ? Stack(
              children: [
                SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: controller
                          .value.size.width,
                      height: controller
                          .value.size.height,
                      child: VideoPlayer(controller),
                    ),
                  ),
                ),

                SafeArea(
                  child: IconButton(
                    color: Colors.white,
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            )
          : const Center(
              child: CircularProgressIndicator(
                color: orangeColor,
              ),
            ),
    );
  }
}