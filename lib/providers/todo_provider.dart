//---IMPORT PACKAGES YANG DIBUTUHKAN---\\
import 'package:flutter/foundation.dart';
import '../models/todo.dart';

//---PROVIDER UNTUK STATE MANAGEMENT - OTAK APLIKASI---\\
class TodoProvider extends ChangeNotifier {
  //---VARIABEL PRIVATE UNTUK MENYIMPAN DATA---\\
  final List<Todo> _todos = [];
  final List<Todo> _completedTodos = [];

  //---GETTER UNTUK MENGAMBIL DATA (READ-ONLY ACCESS)---\\
  List<Todo> get todos => _todos.where((todo) => !todo.isCompleted).toList();
  List<Todo> get completedTodos => _completedTodos;
  int get totalTodos => _todos.length;
  int get completedCount => _completedTodos.length;
  int get pendingCount => todos.length;

  //---FUNGSI UNTUK MENAMBAH TODO BARU---\\
  void addTodo(String title, String description) {
    //---VALIDASI: TITLE TIDAK BOLEH KOSONG---\\
    if (title.trim().isEmpty) {
      throw Exception('Title cannot be empty');
    }
    
    //---BUAT TODO BARU---\\
    final todo = Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      description: description.trim(),
      createdAt: DateTime.now(),
    );
    
    //---TAMBAHKAN KE LIST DAN UPDATE UI---\\
    _todos.add(todo);
    notifyListeners();
  }

  //---FUNGSI UNTUK TOGGLE STATUS TODO (SELESAI/BELUM SELESAI)---\\
  void toggleTodo(String id) {
    //---CARI TODO BERDASARKAN ID---\\
    final todoIndex = _todos.indexWhere((todo) => todo.id == id);
    if (todoIndex != -1) {
      final todo = _todos[todoIndex];
      todo.toggleComplete();
      
      //---KELOLA LIST COMPLETED TODOS---\\
      if (todo.isCompleted) {
        _completedTodos.add(todo);
      } else {
        _completedTodos.removeWhere((t) => t.id == id);
      }
      
      notifyListeners();
    }
  }

  //---FUNGSI UNTUK MENGHAPUS TODO---\\
  void deleteTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    _completedTodos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }

  //---FUNGSI UNTUK MENGHAPUS SEMUA TODO YANG SUDAH SELESAI---\\
  void clearCompleted() {
    _completedTodos.clear();
    _todos.removeWhere((todo) => todo.isCompleted);
    notifyListeners();
  }
}
