import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const MusicScreen(),
    );
  }
}

class MusicScreen extends StatefulWidget {
  const MusicScreen({super.key});

  @override
  State<MusicScreen> createState() => _MusicCard();
}

class _MusicCard extends State<MusicScreen> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sedang Memutar'), centerTitle: true),
      body: Center(
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // cover album
                const Center(
                  child: Icon(Icons.album, size: 100, color: Colors.blueGrey),
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Judul
                        const Text(
                          "Disini ada judul lagu",
                          style: TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 4),

                        // Nama artis
                        const Text(
                          "Disini ada nama artis",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    const Spacer(),

                    // tombol like
                    IconButton(
                      icon: Icon(
                        isLiked ? Icons.favorite : Icons.favorite_border,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        setState(() {
                          isLiked = !isLiked;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


              // children: [
              //   Container(
              //     padding: const EdgeInsets.all(12),
              //     child: Column(
              //       mainAxisAlignment: MainAxisAlignment.end,
              //       children: [
              //         const ListTile(
              //           leading: Icon(Icons.album, color: Colors.white),
              //           title: Text('Di sini ada judul lagu'),
              //           subtitle: Text('di sini ada nama artis'),
              //         ),
              //         Icon(Icons.favorite_border, color: Colors.white),
              //       ],
              //     ),
              //   ),
              // ],
