import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../models/mediamodel.dart';
import '../services/mediaservices.dart';

class MediaScreen extends StatefulWidget {
  @override
  _MediaScreenState createState() => _MediaScreenState();
}

class _MediaScreenState extends State<MediaScreen> {
  final MediaService _service = MediaService();

  MediaFile? _media;
  VideoPlayerController? _controller;

  void _handleMedia(MediaFile? file) {
    if (file == null) return;

    _controller?.dispose();

    if (file.type == MediaType.video) {
      _controller = VideoPlayerController.file(File(file.path))
        ..initialize().then((_) {
          setState(() {
            _media = file;
          });
          _controller!.play();
        });
    } else {
      setState(() {
        _media = file;
      });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Widget buildMediaView() {
    if (_media == null) {
      return Text("Chưa chọn ảnh hoặc video.");
    }

    if (_media!.type == MediaType.image) {
      return Image.file(File(_media!.path), height: 200);
    } else {
      if (_controller != null && _controller!.value.isInitialized) {
        return AspectRatio(
          aspectRatio: _controller!.value.aspectRatio,
          child: VideoPlayer(_controller!),
        );
      }
    }

    return SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Media Picker App")),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () async =>
                _handleMedia(await _service.pickImageGallery()),
            child: Text("Chọn ảnh từ Gallery"),
          ),
          ElevatedButton(
            onPressed: () async =>
                _handleMedia(await _service.captureImage()),
            child: Text("Chụp ảnh từ Camera"),
          ),
          ElevatedButton(
            onPressed: () async =>
                _handleMedia(await _service.pickVideoGallery()),
            child: Text("Chọn video từ Gallery"),
          ),
          ElevatedButton(
            onPressed: () async =>
                _handleMedia(await _service.captureVideo()),
            child: Text("Quay video từ Camera"),
          ),
          SizedBox(height: 20),
          buildMediaView(),
        ],
      ),
    );
  }
}