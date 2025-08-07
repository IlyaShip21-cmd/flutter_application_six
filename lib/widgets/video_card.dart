import 'package:flutter/material.dart';
import 'package:flutter_application_six/gen/strings.g.dart';
import 'package:flutter_application_six/models/video_item_model.dart';

class VideoCard extends StatelessWidget {
  final VideoItemModel video;
  final VoidCallback onTap;
  const VideoCard({super.key, required this.video, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // Image
              Image.network(
                video.previewUrl,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              // Badge
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                  child: Text(
                    t.hd,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              // Play overlay
              Positioned.fill(
                child: Container(
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.play_circle_fill,
                    size: 70,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ),

              // Text overlay
              Positioned(
                bottom: 12,
                left: 12,
                child: Text(
                  video.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(color: Colors.black, blurRadius: 6),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
