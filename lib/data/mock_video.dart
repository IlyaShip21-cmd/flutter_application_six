import 'package:flutter_application_six/config/preview_video_list.dart';
import 'package:flutter_application_six/config/url_video_list.dart';
import 'package:flutter_application_six/gen/strings.g.dart';
import 'package:flutter_application_six/models/video_item_model.dart';

class MockVideo {
  static final List<VideoItemModel> videos = [
    VideoItemModel(
        title: t.tears_of_steel,
        videoUrl: UrlVideoList.tearsOfSteel,
        previewUrl: PreviewVideoList.tearsOfSteelPreview),
    VideoItemModel(
        title: t.sintel,
        videoUrl: UrlVideoList.sintel,
        previewUrl: PreviewVideoList.sintelPreview),
    VideoItemModel(
        title: t.big_buck_bunny,
        videoUrl: UrlVideoList.bigBuckBunny,
        previewUrl: PreviewVideoList.bigBuckBunnyPreview),
    VideoItemModel(
        title: t.elephant_dream,
        videoUrl: UrlVideoList.elephantDream,
        previewUrl: PreviewVideoList.elephantDreamPreview),
  ];
}
