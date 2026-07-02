import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'edit_page.dart';

class DetailPage extends StatelessWidget {
  final Map manga;
  final int index;

  const DetailPage({
    super.key,
    required this.manga,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(manga["title"]),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              manga["title"],
              style: const TextStyle(
                color: Color(0xFF8B5CF6),
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Genre : ${manga["genre"]}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "Chapter : ${manga["chapter"]}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            const Text(
              "Sinopsis",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              manga["description"],
              style: const TextStyle(fontSize: 16),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B5CF6),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EditPage(
                        manga: manga,
                        index: index,
                      ),
                    ),
                  );
                },
                child: const Text("EDIT"),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Hive.box("mangaBox").deleteAt(index);
                  Navigator.pop(context);
                },
                child: const Text("DELETE"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}