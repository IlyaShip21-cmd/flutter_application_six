import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_six/gen/strings.g.dart';
import 'package:flutter_application_six/utils/extension.dart';
import 'package:video_player/video_player.dart';

enum VideoPlayerState {
  uninitialized,
  loading,
  loaded,
  error;
}

class HdVideoPlayer extends StatefulWidget {
  final String title;
  final String videoUrl;
  const HdVideoPlayer({super.key, required this.title, required this.videoUrl});
  @override
  State<HdVideoPlayer> createState() => _HdVideoPlayerState();
}

class _HdVideoPlayerState extends State<HdVideoPlayer> {
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  double _volume = 1.0;
  VideoPlayerState _playerState = VideoPlayerState.uninitialized;
  final TextStyle style = TextStyle(fontSize: 16, fontWeight: FontWeight.w500);

  @override
  void initState() {
    super.initState();
    initializeVideo();
  }

  Future<void> initializeVideo() async {
    setState(() {
      _playerState = VideoPlayerState.loading;
    });
    final controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.videoUrl),
    );
    _videoPlayerController = controller;

    controller.addListener(() {
      if (controller.value.hasError) {
        if (_playerState != VideoPlayerState.error) {
          setState(() {
            _playerState = VideoPlayerState.error;
          });
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Video error:  ${controller.value.errorDescription}',
            ),
          ),
        );
      }
    });

    try {
      await controller.initialize();
      if (!mounted) return;
      setState(() {
        _playerState = VideoPlayerState.loaded;
      });

      _chewieController = _buildChewieController();

      if (mounted) setState(() {});
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _playerState = VideoPlayerState.error;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(t.could_not_upload_video),
          ),
        );
      }
    }
  }

  ChewieController _buildChewieController() {
    return ChewieController(
      videoPlayerController: _videoPlayerController!,
      aspectRatio: 16 / 9,
      autoPlay: true,
      looping: false,
      showControls: true,
      materialProgressColors: ChewieProgressColors(
        playedColor: Colors.red,
        handleColor: Colors.white,
        backgroundColor: Colors.grey,
        bufferedColor: Colors.grey.shade300,
      ),
      placeholder: _chewiePlaceholder(),
      additionalOptions: (context) {
        return [
          OptionItem(
            onTap: (context) {
              setState(() {
                _volume = _volume == 0 ? 1.0 : 0.0;
                _videoPlayerController?.setVolume(_volume);
              });
            },
            iconData: _volume == 0 ? Icons.volume_off : Icons.volume_up,
            title: _volume == 0 ? t.mute : t.unmute,
          ),
        ];
      },
    );
  }

  Container _chewiePlaceholder() {
    return Container(
      color: Colors.black,
      child: Center(
        child: Text(
          widget.title,
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  void _resetControllers() {
    _chewieController?.dispose();
    _videoPlayerController?.dispose();
    _chewieController = null;
    _videoPlayerController = null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
        ),
        body: switch (_playerState) {
          VideoPlayerState.uninitialized || VideoPlayerState.loading => Center(
              child: CircularProgressIndicator(),
            ),
          VideoPlayerState.loaded => SingleChildScrollView(
              child: Column(
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Chewie(controller: _chewieController!),
                  ),
                  20.hs,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(t.volume, style: style),
                      Slider(
                        value: _volume,
                        min: 0,
                        max: 1,
                        onChanged: (value) {
                          setState(() {
                            _volume = value;
                            _videoPlayerController?.setVolume(value);
                          });
                        },
                      ),
                      Text('${(_volume * 100).toInt()}%', style: style),
                    ],
                  ),
                ],
              ),
            ),
          VideoPlayerState.error => Center(
              child: Text(
                t.could_not_upload_video,
                style: TextStyle(
                    color: Colors.red,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
            ),
        });
  }

  @override
  void dispose() {
    _resetControllers();
    super.dispose();
  }
}
