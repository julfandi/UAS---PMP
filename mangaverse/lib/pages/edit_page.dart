import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class EditPage extends StatefulWidget {
  final Map manga;
  final int index;

  const EditPage({
    super.key,
    required this.manga,
    required this.index,
  });

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  late TextEditingController titleController;
  late TextEditingController genreController;
  late TextEditingController chapterController;
  late TextEditingController descriptionController;

  @override
  void initState() {
    super.initState();

    titleController =
        TextEditingController(text: widget.manga["title"]);

    genreController =
        TextEditingController(text: widget.manga["genre"]);

    chapterController =
        TextEditingController(text: widget.manga["chapter"]);

    descriptionController =
        TextEditingController(text: widget.manga["description"]);
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box("mangaBox");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Manga"),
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
                ),
                onPressed: () {

                  box.putAt(
                    widget.index,
                    {
                      "title": titleController.text,
                      "genre": genreController.text,
                      "chapter": chapterController.text,
                      "description": descriptionController.text,
                    },
                  );

                  Navigator.pop(context);
                },
                child: const Text("UPDATE"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}