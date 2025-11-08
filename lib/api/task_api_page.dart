import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'task_api_service.dart';
import 'task_api_model.dart';

class TaskApiPage extends StatefulWidget {
  const TaskApiPage({super.key});

  @override
  State<TaskApiPage> createState() => _TaskApiPageState();
}

class _TaskApiPageState extends State<TaskApiPage> {
  final api = TaskApiService(Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 5),
  )));

  List<TaskDto> data = [];
  final ctrl = TextEditingController();

  Future<void> load() async {
    try {
      final result = await api.getTasks();
      setState(() => data = result);
    } catch (e) {
      showError();
    }
  }

  Future<void> add() async {
    try {
      await api.createTask(TaskDto(title: ctrl.text));
      ctrl.clear();
      load();
    } catch (e) {
      showError();
    }
  }

  Future<void> toggle(TaskDto t) async {
    try {
      await api.updateTask(
        t.id!,
        TaskDto(
          id: t.id,
          title: t.title,
          description: t.description,
          isCompleted: !t.isCompleted,
        ),
      );
      load();
    } catch (_) {
      showError();
    }
  }

  Future<void> del(TaskDto t) async {
    try {
      await api.deleteTask(t.id!);
      load();
    } catch (_) {
      showError();
    }
  }

  void showError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Terjadi error (timeout/retry)")),
    );
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("API CRUD")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  controller: ctrl,
                  decoration: const InputDecoration(
                    labelText: "Judul",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: add, child: const Text("Tambah"))
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: data.map((t) {
                return ListTile(
                  title: Text(t.title),
                  leading: IconButton(
                    icon: Icon(
                      t.isCompleted
                          ? Icons.check_box
                          : Icons.check_box_outline_blank,
                    ),
                    onPressed: () => toggle(t),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => del(t),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
