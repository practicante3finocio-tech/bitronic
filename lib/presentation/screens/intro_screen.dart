import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:go_router/go_router.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  static const String name = 'IntroScreen';

  @override
  State<IntroScreen> createState() => _AssetVideoPlayerState();
}

class _AssetVideoPlayerState extends State<IntroScreen> {
  late VideoPlayerController _controller;

  // Lista de videos
  final List<String> _videos = [
    'assets/videos/0.mp4',
    'assets/videos/1.mp4',
  ];

  int _currentVideoIndex = 0;

  // Mensajes actuales
  String? _currentMessage;
  bool _showHandIcon = false;

  @override
  void initState() {
    super.initState();
    _loadVideo(_currentVideoIndex);
  }

  void _loadVideo(int index) {
    _controller = VideoPlayerController.asset(_videos[index])
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });

    _controller.addListener(() {
      if (!_controller.value.isInitialized) return;

      final position = _controller.value.position.inSeconds;

      // Mensajes según el tiempo del primer video
      if (_currentVideoIndex == 0) {
        if (position >= 2 && position < 5) {
          _updateMessage("¿Listos para una experiencia única?", false);
        } else if (position >= 5 && position < 8) {
          _updateMessage("Utiliza nuestro ATM", false);
        } else if (position >= 8 && position < 12) {
          _updateMessage("Tu solución todo en uno para compras y efectivo", false);
        } else if (position >= 12) {
          _updateMessage("Ven y disfruta de este servicio con un solo toque", true);
        } else {
          _updateMessage(null, false);
        }
      }

      // Cambio de video
      if (position >= _controller.value.duration.inSeconds &&
          !_controller.value.isPlaying) {
        _playNextVideo();
      }
    });
  }

  void _updateMessage(String? message, bool showHandIcon) {
    if (_currentMessage != message || _showHandIcon != showHandIcon) {
      setState(() {
        _currentMessage = message;
        _showHandIcon = showHandIcon;
      });
    }
  }

  void _playNextVideo() {
    _controller.dispose();
    _currentVideoIndex = (_currentVideoIndex + 1) % _videos.length;
    _loadVideo(_currentVideoIndex);
  }

  void _goToNextScreen() {
    context.go('/loading_screen');
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (_) => _goToNextScreen(),
        child: Stack(
          children: [
            Center(
              child: _controller.value.isInitialized
                  ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              )
                  : const CircularProgressIndicator(),
            ),
            // Overlay del mensaje
            if (_currentMessage != null)
              Positioned(
                bottom: 100,
                left: 20,
                right: 20,
                child: Center(
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: _showHandIcon
                        ? Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            _currentMessage!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.touch_app,
                          color: Colors.white,
                          size: 28,
                        ),
                      ],
                    )
                        : Text(
                      _currentMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
