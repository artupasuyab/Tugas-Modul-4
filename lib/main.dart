import 'package:flutter/material.dart';
import 'prefs/prefs_page.dart';
import 'file/file_page.dart';
import 'sqlite/task_sqlite_page.dart';
import 'floor/task_floor_page.dart';
import 'api/task_api_page.dart';

void main() {
  runApp(const ModulApp());
}

class ModulApp extends StatelessWidget {
  const ModulApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Modul W9-10",
      home: const HomeTabs(),
    );
  }
}

class HomeTabs extends StatefulWidget {
  const HomeTabs({super.key});

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Modul W9-10"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Prefs"),
              Tab(text: "File"),
              Tab(text: "SQLite"),
              Tab(text: "Floor"),
              Tab(text: "API"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            PrefsPage(),
            FilePage(),
            TaskSQLitePage(),
            TaskFloorPage(),
            TaskApiPage(),
          ],
        ),
      ),
    );
  }
}
