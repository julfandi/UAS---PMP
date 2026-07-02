import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final titleController = TextEditingController();
  final genreController = TextEditingController();
  final chapterController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final box = Hive.box("mangaBox");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Manga"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Judul Manga",
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: genreController,
              decoration: const InputDecoration(
                labelText: "Genre",
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: chapterController,
              decoration: const InputDecoration(
                labelText: "Chapter",
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Sinopsis",
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B5CF6),
                  foregroundColor: Colors.white,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  box.add({
                    "title": titleController.text,
                    "genre": genreController.text,
                    "chapter": chapterController.text,
                    "description": descriptionController.text,
                  });

                  Navigator.pop(context);
                },
                child: const Text(
                  "SAVE",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}