import 'package:flutter/material.dart';

void main() {
  runApp(const MyMusicApp());
}

class MyMusicApp extends StatelessWidget {
  const MyMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: const MusicPlayerPage(),
    );
  }
}

class MusicPlayerPage extends StatelessWidget {
  const MusicPlayerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(
        child: Text(
          "Pemutar Musik",
          style: TextStyle(fontSize: 18),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        color: Colors.black54,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Expanded(
              child: Icon(Icons.shuffle, color: Colors.white),
            ),
            const Expanded(
              child: Icon(Icons.skip_previous, color: Colors.white),
            ),
            const Flexible(
              flex: 2,
              fit: FlexFit.tight,
              child: Icon(
                Icons.play_circle_fill,
                color: Colors.white,
                size: 50,
              ),
            ),
            const Expanded(
              child: Icon(Icons.skip_next, color: Colors.white),
            ),
            const Expanded(
              child: Icon(Icons.repeat, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
