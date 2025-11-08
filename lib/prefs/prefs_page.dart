import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsPage extends StatefulWidget {
  const PrefsPage({super.key});

  @override
  State<PrefsPage> createState() => _PrefsPageState();
}

class _PrefsPageState extends State<PrefsPage> {
  final TextEditingController _controller = TextEditingController();
  String savedGreeting = "";
  bool darkMode = false;
  bool notifications = false;
  String language = "Indonesia";

  @override
  void initState() {
    super.initState();
    loadPrefs();
  }

  Future<void> loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      savedGreeting = prefs.getString("greeting") ?? "";
      darkMode = prefs.getBool("darkMode") ?? false;
      notifications = prefs.getBool("notifications") ?? false;
      language = prefs.getString("language") ?? "Indonesia";
    });
  }

  Future<void> saveGreeting() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("greeting", _controller.text);
    _controller.clear();
    loadPrefs();
  }

  Future<void> savePrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("darkMode", darkMode);
    await prefs.setBool("notifications", notifications);
    await prefs.setString("language", language);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SharedPreferences")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SwitchListTile(
              value: darkMode,
              title: const Text("Mode Gelap"),
              onChanged: (v) {
                setState(() => darkMode = v);
                savePrefs();
              },
            ),

            SwitchListTile(
              value: notifications,
              title: const Text("Notifikasi"),
              onChanged: (v) {
                setState(() => notifications = v);
                savePrefs();
              },
            ),

            DropdownButtonFormField(
              decoration: const InputDecoration(labelText: "Bahasa"),
              value: language,
              items: ["Indonesia", "English"].map((e) {
                return DropdownMenuItem(value: e, child: Text(e));
              }).toList(),
              onChanged: (v) {
                setState(() => language = v!);
                savePrefs();
              },
            ),

            const SizedBox(height: 16),

            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Tulis Salam",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: saveGreeting,
              child: const Text("Simpan Salam"),
            ),

            const SizedBox(height: 20),
            Text("Tersimpan: $savedGreeting"),
          ],
        ),
      ),
    );
  }
}
