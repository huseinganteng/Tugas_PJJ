//---IMPORT PACKAGES YANG DIBUTUHKAN---\\
import 'package:flutter/material.dart';
import '../models/todo.dart';

//---WIDGET KUSTOM UNTUK MENAMPILKAN SATU ITEM TODO---\\
class TodoCard extends StatelessWidget {
  //---PROPERTI YANG DITERIMA DARI PARENT WIDGET---\\
  final Todo todo;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  //---KONSTRUKTOR---\\
  const TodoCard({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 2,
      child: ListTile(
        //---CHECKBOX UNTUK TOGGLE STATUS TODO---\\
        leading: Checkbox(
          value: todo.isCompleted,
          onChanged: (_) => onToggle(),
          activeColor: Colors.green,
        ),
        
        //---TITLE TODO---\\
        title: Text(
          todo.title,
          style: TextStyle(
            decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
            color: todo.isCompleted ? Colors.grey : null,
          ),
        ),
        
        //---SUBTITLE: DESCRIPTION DAN TIMESTAMP---\\
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //---DESCRIPTION TODO (HANYA TAMPIL KALAU ADA)---\\
            if (todo.description.isNotEmpty)
              Text(
                todo.description,
                style: TextStyle(
                  decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
                  color: todo.isCompleted ? Colors.grey : null,
                ),
              ),
            const SizedBox(height: 4),
            
            //---TIMESTAMP KAPAN TODO DIBUAT---\\
            Text(
              'Created: ${_formatDate(todo.createdAt)}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            
            //---TIMESTAMP KAPAN TODO SELESAI (HANYA TAMPIL KALAU SUDAH SELESAI)---\\
            if (todo.completedAt != null)
              Text(
                'Completed: ${_formatDate(todo.completedAt!)}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.green[600],
                ),
              ),
          ],
        ),
        
        //---TOMBOL DELETE---\\
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
        isThreeLine: true,
      ),
    );
  }

  //---FUNGSI UNTUK FORMAT TANGGAL---\\
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
