import 'package:flutter/material.dart';

void main() {
  runApp(const MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  const MyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "TikTok Profile",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.pink),
      home: const TikTokProfileScreen(),
    );
  }
}

class TikTokProfileScreen extends StatelessWidget {
  const TikTokProfileScreen({super.key});

  // Daftar thumbnail video
  final List<String> videoThumbnails = const [
    "assets/post1.png",
    "assets/post2.png",
    "assets/post3.png",
    "assets/post4.png",
    "assets/post5.png",
    "assets/post6.png",
    "assets/post7.png",
    "assets/post8.png",
    "assets/post9.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Foto Profil
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("assets/profile.jpg"),
              ),

              const SizedBox(height: 12),

              // Nama & Username
              const Text(
                "Rava Mahdi Mahdaveka",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
              const Text(
                "@rava",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),

              const SizedBox(height: 16),

              // Statistik
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  statItem("1", "Following"),
                  statItem("100M", "Followers"),
                  statItem("256M", "Likes"),
                ],
              ),

              const SizedBox(height: 16),

              // Tombol Edit Profile
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[850],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {},
                child: const Text("Edit Profile",
                    style: TextStyle(color: Colors.white)),
              ),

              const SizedBox(height: 16),

              // Bio
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  "✨ UI&UX DESIGN | Sharing trick & tips 🚀\n"
                  "👨‍🎓 Informatics Student\n"
                  "🏛️ Faculty of Engineering\n"
                  "🎓 Mulawarman University\n"
                  "📧 email: ravamahdi25@gmail.com  ",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
              ),

              const SizedBox(height: 24),

              // Grid Video
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(4),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 4,
                  mainAxisSpacing: 4,
                ),
                itemCount: videoThumbnails.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => VideoDetailScreen(
                            imagePath: videoThumbnails[index],
                          ),
                        ),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.asset(
                        videoThumbnails[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget statItem(String count, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Text(count,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        ],
      ),
    );
  }
}

class VideoDetailScreen extends StatelessWidget {
  final String imagePath;

  const VideoDetailScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Video",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: Image.asset(imagePath, fit: BoxFit.contain),
      ),
    );
  }
}
