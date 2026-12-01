import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:audioplayers/audioplayers.dart';

class UtilisationImage extends StatefulWidget {
  const UtilisationImage({super.key});

  @override
  State<UtilisationImage> createState() => _UtilisationImageState();
}

class _UtilisationImageState extends State<UtilisationImage> {
  late VideoPlayerController _video;
  final AudioPlayer _audio = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _video = VideoPlayerController.networkUrl(Uri.parse('https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'))..initialize().then((_) => setState(() {}));
  }

  @override
  void dispose() {
    _video.dispose();
    _audio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('utilisation Image'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(30),
            child: Column(
              children: [
                Text('test statless', style: TextStyle(fontSize: 35, color: Colors.green),),
                SizedBox(height: 40,),
                Image.asset('assets/images/photo.jpg', width: 250, height: 250,),
                SizedBox(height: 40,),
                Text('Image depuis Url\n', style: TextStyle(fontSize: 25, color: Colors.green),),
                SizedBox(height: 40,),
                Image.network('https://img.magnific.com/vecteurs-premium/illustration-icone-test_430232-32.jpg?semt=ais_hybrid&w=740&q=80', width: 300, height: 300,),
                SizedBox(height: 40,),
                Text('Vidéo depuis Url\n', style: TextStyle(fontSize: 25, color: Colors.green),),
                SizedBox(height: 10,),
                _video.value.isInitialized ? SizedBox(width: 300, height: 200, child: VideoPlayer(_video),) : CircularProgressIndicator(),
                SizedBox(height: 10,),
                IconButton(iconSize: 40, color: Colors.green, icon: Icon(_video.value.isPlaying ? Icons.pause : Icons.play_arrow), onPressed: () { setState(() { _video.value.isPlaying ? _video.pause() : _video.play(); }); },),
                SizedBox(height: 40,),
                Text('Audio depuis Url\n', style: TextStyle(fontSize: 25, color: Colors.green),),
                SizedBox(height: 10,),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  IconButton(iconSize: 40, color: Colors.green, icon: Icon(Icons.play_arrow), onPressed: () { _audio.play(UrlSource('https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3')); },),
                  IconButton(iconSize: 40, color: Colors.green, icon: Icon(Icons.pause), onPressed: () { _audio.pause(); },),
                  IconButton(iconSize: 40, color: Colors.green, icon: Icon(Icons.stop), onPressed: () { _audio.stop(); },),
                ],),
              ],
            ),
          ),
        ),
      ),
    );
  }
}