//---MODEL DATA TODO - TEMPLATE UNTUK SETIAP TODO---\\
class Todo {
  //---PROPERTI-PROPERTI TODO---\\
  final String id;           // ID unik untuk setiap todo (seperti nomor KTP)
  final String title;        // Judul todo (contoh: "Belajar Flutter")
  final String description;  // Deskripsi detail todo (contoh: "Buat aplikasi todo")
  final DateTime createdAt;  // Kapan todo dibuat (timestamp)
  bool isCompleted;          // Status apakah todo sudah selesai atau belum
  DateTime? completedAt;     // Kapan todo diselesaikan (bisa null kalau belum selesai)

  //---KONSTRUKTOR - FUNGSI UNTUK MEMBUAT TODO BARU---\\
  Todo({
    required this.id,                    // ID wajib ada
    required this.title,                 // Title wajib ada
    required this.description,           // Description wajib ada
    required this.createdAt,             // CreatedAt wajib ada
    this.isCompleted = false,            // Default belum selesai
    this.completedAt,                    // Default null (belum selesai)
  });

  //---FUNGSI UNTUK TOGGLE STATUS TODO (SELESAI/BELUM SELESAI)---\\
  void toggleComplete() {
    isCompleted = !isCompleted;                    // Balik status (true jadi false, false jadi true)
    completedAt = isCompleted ? DateTime.now() : null; // Kalau selesai, set waktu sekarang. Kalau belum, set null
  }

  //---FUNGSI UNTUK COPY TODO DENGAN PERUBAHAN TERTENTU---\\
  Todo copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? createdAt,
    bool? isCompleted,
    DateTime? completedAt,
  }) {
    return Todo(
      id: id ?? this.id,                           // Pakai id baru kalau ada, kalau tidak pakai yang lama
      title: title ?? this.title,                  // Pakai title baru kalau ada, kalau tidak pakai yang lama
      description: description ?? this.description, // Pakai description baru kalau ada, kalau tidak pakai yang lama
      createdAt: createdAt ?? this.createdAt,      // Pakai createdAt baru kalau ada, kalau tidak pakai yang lama
      isCompleted: isCompleted ?? this.isCompleted, // Pakai isCompleted baru kalau ada, kalau tidak pakai yang lama
      completedAt: completedAt ?? this.completedAt, // Pakai completedAt baru kalau ada, kalau tidak pakai yang lama
    );
  }
}
