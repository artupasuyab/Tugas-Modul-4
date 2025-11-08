import 'package:flutter/material.dart';
import 'app_database.dart';
import 'task_entity.dart';

class TaskFloorPage extends StatefulWidget {
  const TaskFloorPage({super.key});

  @override
  State<TaskFloorPage> createState() => _TaskFloorPageState();
}

class _TaskFloorPageState extends State<TaskFloorPage> {
  late Future<AppDatabase> dbFuture;
  final titleCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    dbFuture = $FloorAppDatabase.databaseBuilder('floor.db').build();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: dbFuture,
      builder: (context, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());

        final db = snap.data!;
        return StreamBuilder<List<Task>>(
          stream: db.taskDao.findAllStream(),
          builder: (context, listSnap) {
            if (!listSnap.hasData) return const Center(child: Text("Loading..."));

            final tasks = listSnap.data!;
            return Scaffold(
              appBar: AppBar(title: const Text("Floor ORM")),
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
                        ElevatedButton(
                          onPressed: () async {
                            await db.taskDao.insertTask(
                              Task(title: titleCtrl.text),
                            );
                            titleCtrl.clear();
                          },
                          child: const Text("Tambah"),
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      children: tasks.map((t) {
                        return ListTile(
                          title: Text(t.title),
                          leading: IconButton(
                            icon: Icon(
                              t.isCompleted
                                  ? Icons.check_box
                                  : Icons.check_box_outline_blank,
                            ),
                            onPressed: () async {
                              await db.taskDao.updateTask(
                                Task(
                                  id: t.id,
                                  title: t.title,
                                  description: t.description,
                                  isCompleted: !t.isCompleted,
                                ),
                              );
                            },
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => db.taskDao.deleteTask(t),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
