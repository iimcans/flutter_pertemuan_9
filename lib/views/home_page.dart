import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/todo_controllers.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<TodoController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),

      // 🔥 APPBAR GRADIENT
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'TO_DO Manager',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purpleAccent],
            ),
          ),
        ),
        actions: [
          PopupMenuButton<FilterOption>(
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onSelected: ctrl.setFilter,
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: FilterOption.all,
                child: Text("Semua"),
              ),
              PopupMenuItem(
                value: FilterOption.active,
                child: Text("Aktif"),
              ),
              PopupMenuItem(
                value: FilterOption.completed,
                child: Text("Selesai"),
              ),
            ],
          ),
        ],
      ),

      // 🔥 BODY
      body: ctrl.todos.isEmpty
          ? const Center(
              child: Text(
                "Belum ada tugas 😄",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: ctrl.todos.length,
              itemBuilder: (context, index) {
                final todo = ctrl.todos[index];

                return Card(
                  key: ValueKey(todo.id),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    leading: Checkbox(
                      value: todo.completed,
                      onChanged: (_) {
                        ctrl.toggleTodo(todo.id);
                      },
                    ),
                    title: Text(
                      todo.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        decoration: todo.completed
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    subtitle: todo.isImportant
                        ? const Text(
                            "Penting",
                            style: TextStyle(color: Colors.red),
                          )
                        : null,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        ctrl.removeTodo(todo.id);
                      },
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton.extended(
  backgroundColor: Colors.deepPurple,
  foregroundColor: Colors.white, // 🔥 ini bikin text + icon putih
  onPressed: () {
    Navigator.pushNamed(context, '/add');
  },
  icon: const Icon(Icons.add),
  label: const Text("Tambah"),
),
    );
  }
}