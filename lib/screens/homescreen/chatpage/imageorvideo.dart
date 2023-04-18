import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:talk/models/message.dart';
import 'package:talk/services/adaptive%20and%20responsive/showimage.dart';
import 'package:video_player/video_player.dart';

class ImageOrVideo extends StatelessWidget {
  const ImageOrVideo({
    Key? key,
    required this.size,
    required this.message,
    required this.thisuser,
  }) : super(key: key);
  final Size size;
  final Message message;
  final bool thisuser;

  @override
  Widget build(BuildContext context) {
    if (message.isimage) {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.05,
          vertical: size.height * 0.01,
        ),
        child: GestureDetector(
          onTap: (() => showimage(
                context: context,
                imageurl: message.fileurl.toString(),
                size: size,
              )),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: const Radius.circular(30),
              bottomRight: const Radius.circular(30),
              topLeft: thisuser
                  ? const Radius.circular(30)
                  : const Radius.circular(0),
              topRight: thisuser
                  ? const Radius.circular(0)
                  : const Radius.circular(30),
            ),
            child: Image.network(
              message.fileurl.toString(),
              width: size.width * 0.4,
              height: size.height * 0.2,
              fit: BoxFit.fill,
            ),
          ),
        ),
      );
    } else {
      return VideoWidget(thisuser: thisuser, message: message, size: size);
    }
  }
}

class VideoWidget extends StatefulWidget {
  const VideoWidget(
      {Key? key,
      required this.thisuser,
      required this.message,
      required this.size})
      : super(key: key);
  final bool thisuser;
  final Message message;
  final Size size;
  @override
  // ignore: library_private_types_in_public_api
  _VideoWidgetState createState() => _VideoWidgetState();
}

class _VideoWidgetState extends State<VideoWidget> {
  late VideoPlayerController _controller;
  @override
  void initState() {
    _controller =
        VideoPlayerController.network(widget.message.fileurl.toString())
          ..initialize().then(
            (value) {
              setState(() {});
            },
          );
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: widget.size.width * 0.05,
        vertical: widget.size.height * 0.01,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          bottomLeft: const Radius.circular(30),
          bottomRight: const Radius.circular(30),
          topLeft: widget.thisuser
              ? const Radius.circular(30)
              : const Radius.circular(0),
          topRight: widget.thisuser
              ? const Radius.circular(0)
              : const Radius.circular(30),
        ),
        child: _controller.value.isInitialized
            ? GestureDetector(
                onTap: () {
                  if (_controller.value.isPlaying) {
                    _controller.pause();
                  } else {
                    _controller.play();
                  }
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: widget.size.width * 0.4,
                      height: widget.size.height * 0.2,
                      child: VideoPlayer(_controller),
                    ),
                    Icon(
                      Platform.isAndroid
                          ? Icons.play_arrow
                          : CupertinoIcons.play,
                      color: Colors.grey[700],
                      size: 50,
                    ),
                  ],
                ),
              )
            : SizedBox(
                width: widget.size.width * 0.4,
                height: widget.size.height * 0.2,
                child: Center(
                  child: LoadingAnimationWidget.threeRotatingDots(
                      color: Colors.green, size: 20),
                ),
              ),
      ),
    );
  }
}
