import 'package:flutter/material.dart';
import 'package:flutter_application_six/data/mock_video.dart';
import 'package:flutter_application_six/gen/strings.g.dart';
import 'package:flutter_application_six/styles/app_styles.dart';
import 'package:flutter_application_six/widgets/hd_video_player.dart';
import 'package:flutter_application_six/widgets/video_card.dart';

class VideoListScreen extends StatelessWidget {
  const VideoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            t.hd_video_player,
            style: AppStyles.appBarStyle,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: MockVideo.videos.length,
        itemBuilder: (context, index) {
          final video = MockVideo.videos[index];
          return VideoCard(
              video: video,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HdVideoPlayer(
                      title: video.title,
                      videoUrl: video.videoUrl,
                    ),
                  ),
                );
              });
        },
      ),
    );
  }
}
