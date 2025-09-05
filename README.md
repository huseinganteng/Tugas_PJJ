# Mini To-Do App (Flutter)

## Deskripsi
Aplikasi sederhana untuk mengelola daftar tugas harian. Tema warnanya menggunakan kombinasi biru dan hijau yang fresh dan modern.

Widget customnya ada TodoCard, AddTodoDialog, dan statistik cards di home screen.

## Fitur:
- ✅ Tambah, centang, hapus tugas
- ✅ Halaman history menampilkan total completed & completion rate
- ✅ Statistik real-time di home screen
- ✅ Validasi form input
- ✅ Navigation antar halaman

## Widget Tree Singkat
```
MaterialApp
└── ChangeNotifierProvider
    └── HomeScreen
        ├── AppBar (dengan badge history)
        ├── StatCards (Total, Pending, Completed)
        └── ListView (TodoCard widgets)
            └── FloatingActionButton
                └── AddTodoDialog
                    ├── TextFormField (Title)
                    └── TextFormField (Description)
└── HistoryScreen
    ├── AppBar
    ├── StatCards (Completed, Completion Rate)
    └── ListView (Completed TodoCard widgets)
```

## Pendekatan State
Pendekatan state yang saya pilih adalah Provider (ChangeNotifier). Dipilih karena mudah dipahami, performa bagus, dan bisa dipakai untuk aplikasi yang lebih besar nanti.

## Struktur File
```
lib/
├── main.dart
├── models/todo.dart
├── providers/todo_provider.dart
├── screens/
│   ├── home_screen.dart
│   └── history_screen.dart
└── widgets/
    ├── todo_card.dart
    └── add_todo_dialog.dart
```

## Cara Menjalankan
```bash
flutter pub get
flutter run
```

## Dependencies
- provider: ^6.1.2
- flutter/material.dart