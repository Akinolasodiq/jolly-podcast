import 'package:flutter/material.dart';

class PodcastListPage extends StatelessWidget {
  const PodcastListPage({super.key});

  // Dummy podcast list with random Unsplash images
  final List<Map<String, String>> podcasts = const [
    {
      "title": "Business Insights",
      "thumbnail":
          "https://media.istockphoto.com/id/1323913770/photo/company-management-on-a-meeting.jpg?s=170667a&w=0&k=20&c=wiJQgxqCepQJ58MjRa-JfjrVmzoykokTp6g97XntCsE=",
    },
    {
      "title": "Tech Talk",
      "thumbnail":
          "https://exchange4media.gumlet.io/news-photo/148109-AIEcosystempic.jpg",
    },
    {
      "title": "Movie Reviews",
      "thumbnail":
          "https://ichef.bbci.co.uk/ace/standard/976/childrens/childrens-binarystore/cbbc/bp-film-review-title.jpg",
    },
    {
      "title": "Educational Podcasts",
      "thumbnail":
          "https://cdn.prod.website-files.com/5f46c318c843828732a6f8e2/6502da01be05d74e7c6d5f6a_Top-educational-software-800.webp",
    },
    {
      "title": "Gaming Updates",
      "thumbnail":
          "https://cdn.mos.cms.futurecdn.net/YkFkPtd4sJ9PsPMJZSEybJ.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Podcasts"),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: podcasts.length,
        itemBuilder: (context, index) {
          final podcast = podcasts[index];
          return Card(
            color: Colors.black,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  podcast["thumbnail"]!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 60,
                      height: 60,
                      color: Colors.grey[300],
                      child: const Icon(Icons.podcasts, color: Colors.white),
                    );
                  },
                ),
              ),
              title: Text(
                podcast["title"]!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(
                Icons.more_vert_rounded,
                size: 16,
                color: Colors.white,
              ),
            ),
          );
        },
      ),
    );
  }
}
