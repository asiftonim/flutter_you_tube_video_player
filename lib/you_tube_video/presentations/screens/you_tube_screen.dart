import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';


class YoutubeLinkPlayer extends StatefulWidget {
  const YoutubeLinkPlayer({super.key});

  @override
  State<YoutubeLinkPlayer> createState() => _YoutubeLinkPlayerState();
}

class _YoutubeLinkPlayerState extends State<YoutubeLinkPlayer> {
  final TextEditingController _linkController = TextEditingController();
  YoutubePlayerController? _youtubeController;
  String? _videoId;

  void _loadVideo() {
    final url = _linkController.text.trim();

    // URL থেকে ভিডিও আইডি বের করা
    final id = YoutubePlayer.convertUrlToId(url);
    if (id != null) {
      setState(() {
        _videoId = id;
        _youtubeController = YoutubePlayerController(
          initialVideoId: id,
          flags: const YoutubePlayerFlags(
            autoPlay: true,
            mute: false,
          ),
        );
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('❌ Please enter a valid YouTube link')),
      );
    }
  }

  @override
  void dispose() {
    _youtubeController?.dispose();
    _linkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("YouTube Link Player")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _linkController,
              decoration: InputDecoration(
                labelText: "Enter YouTube video link",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.play_arrow),
                  onPressed: _loadVideo,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // যদি ভিডিও আইডি সেট করা থাকে তাহলে ভিডিও প্লেয়ার দেখাও
            if (_videoId != null && _youtubeController != null)
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40)
                ),
                child: YoutubePlayer(
                  controller: _youtubeController!,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.redAccent,
                ),
              )
            else
              const Text(
                "🔍 Paste a YouTube link above to play the video",
                style: TextStyle(color: Colors.grey),
              ),
          ],
        ),
      ),
    );
  }
}
