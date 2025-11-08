import 'package:flutter/material.dart';
import 'db_helper.dart';

class TaskSQLitePage extends StatefulWidget {
  const TaskSQLitePage({super.key});

  @override
  State<TaskSQLitePage> createState() => _TaskSQLitePageState();
}

class _TaskSQLitePageState extends State<TaskSQLitePage> {
  final titleCtrl = TextEditingController();
  final searchCtrl = TextEditingController();

  List<Map<String, dynamic>> tasks = [];
  int page = 0;
  final int limit = 5;

  Future<void> loadData() async {
    final result = await DbHelper.search(searchCtrl.text, limit, page * limit);
    setState(() => tasks = result);
  }

  Future<void> addTask() async {
    await DbHelper.insert({
      "title": titleCtrl.text,
      "description": "",
      "isCompleted": 0
    });
    titleCtrl.clear();
    loadData();
  }

  Future<void> toggleStatus(int id, int current) async {
    await DbHelper.update(id, {"isCompleted": current == 1 ? 0 : 1});
    loadData();
  }

  Future<void> deleteTask(int id) async {
    await DbHelper.delete(id);
    loadData();
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SQLite")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: "Judul",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: addTask, child: const Text("Tambah")),
                const SizedBox(height: 12),
                TextField(
                  controller: searchCtrl,
                  decoration: const InputDecoration(
                    labelText: "Cari...",
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) => loadData(),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: tasks.map((t) {
                return ListTile(
                  title: Text(t["title"]),
                  leading: IconButton(
                    icon: Icon(
                      t["isCompleted"] == 1
                          ? Icons.check_box
                          : Icons.check_box_outline_blank,
                    ),
                    onPressed: () => toggleStatus(t["id"], t["isCompleted"]),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => deleteTask(t["id"]),
                  ),
                );
              }).toList(),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: page > 0
                    ? () {
                  setState(() => page--);
                  loadData();
                }
                    : null,
                child: const Text("Prev"),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() => page++);
                  loadData();
                },
                child: const Text("Next"),
              ),
            ],
          )
        ],
      ),
    );
  }
}
