import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPreview extends StatefulWidget {
  final double? height;
  final double? width;
  final String? videoPath;

  const VideoPreview({
    this.height,
    this.width,
    this.videoPath,
    super.key,
  });

  @override
  State<VideoPreview> createState() => _VideoPreviewState();
}

class _VideoPreviewState extends State<VideoPreview> {
  VideoPlayerController? _controller;

  @override
  void initState() {
    super.initState();

    if (widget.videoPath != null) {
      _controller =
          VideoPlayerController.networkUrl(Uri.parse(widget.videoPath!))
            ..initialize()
            ..setVolume(0)
            ..setLooping(true);
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _togglePlay() {
    if (_controller == null) return;

    if (_controller!.value.isPlaying) {
      _controller!.pause();
    } else {
      _controller!.play();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null) return const SizedBox();

    return SizedBox(
      width: widget.width ?? 200,
      height: widget.height ?? 200,
      child: ValueListenableBuilder<VideoPlayerValue>(
        valueListenable: _controller!,
        builder: (context, value, child) {
          if (!value.isInitialized) {
            return const Center(child: CircularProgressIndicator());
          }

          return Stack(
            alignment: Alignment.center,
            children: [
              SizedBox.expand(
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: value.size.width,
                    height: value.size.height,
                    child: VideoPlayer(_controller!),
                  ),
                ),
              ),
              GestureDetector(
                onTap: _togglePlay,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.black45,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    value.isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 35,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}