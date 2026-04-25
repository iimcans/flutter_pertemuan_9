import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/todo_controllers.dart';

class AddTodoPage extends StatefulWidget {
  const AddTodoPage({super.key});

  @override
  State<AddTodoPage> createState() => _AddTodoPageState();
}

class _AddTodoPageState extends State<AddTodoPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  bool _isImportant = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  void _saveTodo() {
    if (_formKey.currentState!.validate()) {
      final ctrl = context.read<TodoController>();

      ctrl.addTodo(
        _titleCtrl.text.trim(),
        isImportant: _isImportant,
      );

      // ✅ tampilkan dulu snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Tugas berhasil ditambahkan")),
      );

      // ✅ baru pindah halaman
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Tambah Tugas Baru',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _titleCtrl,
                  autofocus: true,
                  decoration: const InputDecoration(
                    labelText: 'Judul Tugas',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: const Text("Penting"),
                  value: _isImportant,
                  onChanged: (val) {
                    setState(() {
                      _isImportant = val;
                    });
                  },
                ),
                const SizedBox(height: 20),
                ElevatedButton(
  onPressed: _saveTodo,
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.deepPurple,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(vertical: 14),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    elevation: 4,
  ),
  child: const Text(
    "Simpan Tugas",
    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  ),
),
              ],
            ),
          ),
        ),
      ),
    );
  }
}