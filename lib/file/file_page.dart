import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class FilePage extends StatefulWidget {
  const FilePage({super.key});

  @override
  State<FilePage> createState() => _FilePageState();
}

class _FilePageState extends State<FilePage> {
  int counter = 0;
  Map<String, dynamic>? profile;

  Future<String> get filePath async {
    final dir = await getApplicationDocumentsDirectory();
    return "${dir.path}/counter.txt";
  }

  Future<String> get profilePath async {
    final dir = await getApplicationDocumentsDirectory();
    return "${dir.path}/profile.json";
  }

  Future<void> readCounter() async {
    try {
      final file = File(await filePath);
      final text = await file.readAsString();
      setState(() => counter = int.parse(text));
    } catch (_) {
      counter = 0;
    }
  }

  Future<void> writeCounter() async {
    final file = File(await filePath);
    await file.writeAsString("$counter");
  }

  Future<void> saveProfile() async {
    final file = File(await profilePath);
    final data = {
      "name": "User Baru",
      "email": "user@example.com",
      "age": 20,
    };
    await file.writeAsString(jsonEncode(data));
    readProfile();
  }

  Future<void> readProfile() async {
    try {
      final file = File(await profilePath);
      final text = await file.readAsString();
      setState(() => profile = jsonDecode(text));
    } catch (e) {
      profile = null;
    }
  }

  Future<void> deleteProfile() async {
    final file = File(await profilePath);
    if (await file.exists()) await file.delete();
    profile = null;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    readCounter();
    readProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("File Storage")),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          setState(() => counter++);
          await writeCounter();
        },
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Counter: $counter", style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: saveProfile,
              child: const Text("Simpan profile.json"),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: deleteProfile,
              child: const Text("Hapus profile.json"),
            ),

            const SizedBox(height: 16),
            Text("Profile: ${profile ?? 'Tidak ada'}"),
          ],
        ),
      ),
    );
  }
}
