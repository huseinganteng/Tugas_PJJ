# Todo App - Flutter State Management Demo

## Deskripsi Aplikasi

Aplikasi Todo sederhana yang mendemonstrasikan konsep state management dalam Flutter menggunakan Provider package. Aplikasi ini memungkinkan pengguna untuk:

- Menambah todo baru dengan title dan deskripsi
- Menandai todo sebagai selesai/belum selesai
- Melihat riwayat todo yang sudah selesai
- Menghapus todo
- Melihat statistik todo (total, pending, completed)

## Fitur Utama

### 1. Dua Layar (Screens)
- **Home Screen**: Layar utama untuk mengelola todo aktif
- **History Screen**: Layar untuk melihat todo yang sudah selesai

### 2. State Management
Menggunakan **Provider** dengan `ChangeNotifier` untuk mengelola state aplikasi secara reaktif.

### 3. Widget Kustom
- `TodoCard`: Widget untuk menampilkan item todo
- `AddTodoDialog`: Dialog untuk menambah todo baru

### 4. Validasi
- Title todo tidak boleh kosong
- Form validation dengan error handling

## Struktur Widget Tree

```
MaterialApp
└── ChangeNotifierProvider<TodoProvider>
    └── HomeScreen
        ├── AppBar
        ├── Body
        │   ├── EmptyState (jika tidak ada todo)
        │   └── Column
        │       ├── StatCards (Total, Pending, Completed)
        │       └── ListView.builder
        │           └── TodoCard (untuk setiap todo)
        └── FloatingActionButton
            └── AddTodoDialog
                ├── Form
                │   ├── TextFormField (Title)
                │   └── TextFormField (Description)
                └── Actions (Cancel, Add)

HistoryScreen
├── AppBar
└── Body
    ├── EmptyState (jika tidak ada completed todo)
    └── Column
        ├── Header dengan statistik
        └── ListView.builder
            └── TodoCard (untuk setiap completed todo)
```

## Pendekatan State Management

### Provider dengan ChangeNotifier

**Alasan memilih Provider:**
1. **Resmi dan Direkomendasikan**: Provider adalah solusi state management yang direkomendasikan oleh tim Flutter
2. **Mudah Dipahami**: Konsep yang sederhana untuk pemula
3. **Performance**: Hanya rebuild widget yang benar-benar membutuhkan update
4. **Testing**: Mudah untuk di-test
5. **Scalable**: Dapat dikembangkan untuk aplikasi yang lebih kompleks

### Implementasi State Management

```dart
class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];
  final List<Todo> _completedTodos = [];

  // Getters untuk mengakses data
  List<Todo> get todos => _todos.where((todo) => !todo.isCompleted).toList();
  List<Todo> get completedTodos => _completedTodos;
  
  // Methods untuk mengubah state
  void addTodo(String title, String description) {
    // Logic untuk menambah todo
    notifyListeners(); // Memberitahu widget untuk rebuild
  }
  
  void toggleTodo(String id) {
    // Logic untuk toggle status todo
    notifyListeners();
  }
}
```

### Consumer dan context.watch()

```dart
Consumer<TodoProvider>(
  builder: (context, todoProvider, child) {
    return ListView.builder(
      itemCount: todoProvider.todos.length,
      itemBuilder: (context, index) {
        // Build todo items
      },
    );
  },
)
```

## Struktur File

```
lib/
├── main.dart                 # Entry point dengan Provider setup
├── models/
│   └── todo.dart            # Model data Todo
├── providers/
│   └── todo_provider.dart   # State management dengan ChangeNotifier
├── screens/
│   ├── home_screen.dart     # Layar utama
│   └── history_screen.dart  # Layar riwayat
└── widgets/
    ├── todo_card.dart       # Widget kustom untuk todo item
    └── add_todo_dialog.dart # Dialog untuk menambah todo
```

## Cara Menjalankan

1. Pastikan Flutter SDK sudah terinstall
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Jalankan aplikasi:
   ```bash
   flutter run
   ```

## Dependencies

- `flutter`: SDK Flutter
- `provider: ^6.1.2`: State management
- `cupertino_icons: ^1.0.8`: Icons

## Testing

Aplikasi dapat di-test dengan:
1. **Hot Reload**: Perubahan kode langsung terlihat
2. **State Persistence**: State tidak hilang saat hot reload
3. **Navigation**: Perpindahan antar layar berfungsi dengan baik
4. **Validation**: Form validation bekerja dengan benar

## Screenshot/Demo

Aplikasi menunjukkan:
- State berubah secara reaktif saat menambah/menghapus todo
- Perpindahan data antar layar (Home ↔ History)
- UI yang update otomatis saat state berubah
- Validasi form yang bekerja dengan baik

## Kesimpulan

Aplikasi ini berhasil mendemonstrasikan:
- ✅ Penggunaan Provider untuk state management
- ✅ Pemisahan concern dengan struktur file yang rapi
- ✅ Widget kustom yang reusable
- ✅ Validasi dan error handling
- ✅ UI/UX yang konsisten dan user-friendly
- ✅ Navigation antar layar dengan data yang ter-sync

Aplikasi ini memenuhi semua persyaratan teknis yang diminta dan dapat dijadikan sebagai contoh implementasi state management yang baik dalam Flutter.