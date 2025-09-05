//---IMPORT PACKAGES YANG DIBUTUHKAN---\\
import 'package:flutter/material.dart';

//---DIALOG UNTUK MENAMBAH TODO BARU---\\
class AddTodoDialog extends StatefulWidget {
  const AddTodoDialog({super.key});

  @override
  State<AddTodoDialog> createState() => _AddTodoDialogState();
}

//---STATE CLASS UNTUK DIALOG (KARENA PERLU MANAGE FORM INPUT)---\\
class _AddTodoDialogState extends State<AddTodoDialog> {
  //---CONTROLLER UNTUK MENGATUR INPUT FIELD---\\
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  //---CLEANUP CONTROLLER SAAT WIDGET DIHAPUS---\\
  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      //---JUDUL DIALOG---\\
      title: const Text('Add New Todo'),
      
      //---ISI DIALOG: FORM INPUT---\\
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            //---FIELD INPUT TITLE---\\
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.title),        
              ),
              //---VALIDASI: TITLE TIDAK BOLEH KOSONG---\\
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a title';  
                }
                return null;  
              },
            ),
            const SizedBox(height: 16),
            
            //---FIELD INPUT DESCRIPTION---\\
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description (optional)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
      
      //---TOMBOL AKSI DIALOG---\\
      actions: [
        //---TOMBOL CANCEL---\\
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        
        //---TOMBOL ADD---\\
        ElevatedButton(
          onPressed: () {
            //---VALIDASI FORM SEBELUM SUBMIT---\\
            if (_formKey.currentState!.validate()) {
              //---KIRIM DATA BALIK KE PARENT WIDGET---\\
              Navigator.of(context).pop({
                'title': _titleController.text,
                'description': _descriptionController.text,
              });
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
