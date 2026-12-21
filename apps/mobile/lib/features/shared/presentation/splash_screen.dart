import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

import 'package:ironlife/app/routes/app_router.dart';

/// Foundation splash screen playing the 6-second IRONLIFE logo animation.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const Duration _splashDuration = Duration(seconds: 6);
  static const String _logoVideoAsset =
      'assets/animations/logo_animation_IRONLIFE.mp4';

  late final VideoPlayerController _controller;
  Timer? _navigationTimer;
  bool _isVideoReady = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(_logoVideoAsset);
    _initVideo();
    _navigationTimer = Timer(_splashDuration, _navigateToHome);
  }

  Future<void> _initVideo() async {
    try {
      await _controller.initialize();
      await _controller.setLooping(false);
      await _controller.play();
      if (mounted) {
        setState(() {
          _isVideoReady = true;
        });
      }
    } catch (_) {
      // Fallback to static logo if video platform channel is unavailable (e.g. tests).
    }
  }

  void _navigateToHome() {
    if (!mounted) return;
    context.go(AppRoutes.home);
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: _isVideoReady
            ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              )
            : Image.asset(
                'assets/icons/app_icon.jpg',
                width: 160,
                height: 160,
                fit: BoxFit.contain,
              ),
      ),
    );
  }
}
