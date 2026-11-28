import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:nots/db/database-helper.dart';
import 'package:nots/main.dart';

class UpdateNote extends StatefulWidget {
  final note;
  UpdateNote({required this.note});
  @override
  State<StatefulWidget> createState() => _UpdateNoteState();
}

class _UpdateNoteState extends State<UpdateNote> {
  final _formKey = GlobalKey<FormState>();
  final database = DatabaseHelper();
  TextEditingController _titleController = TextEditingController();
  TextEditingController _DescriptionController = TextEditingController();
  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController(text: widget.note["title"] ?? "");

    _DescriptionController = TextEditingController(
      text: widget.note["description"] ?? "",
    );
  }

  Future<void> submitform() async {
    if (_formKey.currentState!.validate()) {
      await database.updateNote(
        widget.note["id"],
        _titleController.text.trim(),
        _DescriptionController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Update"),
        backgroundColor: Colors.grey.shade200,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Card(
              elevation: 2,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _titleController,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey.shade600),
                          ),
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.edit_attributes_outlined),
                          labelText: "Note Title",
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.red),
                          ),
                        ),
                        validator: (value) {
                          if (value == null) {
                            return "Title is Required";
                          }
                          if (value!.length < 3) {
                            return "title must be 3 chars";
                          }
                        },
                      ),
                      SizedBox(height: 8),
                      TextFormField(
                        controller: _DescriptionController,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: "Note description",
                        ),
                        maxLines: 7,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Description is Required";
                          }
                        },
                      ),
                      SizedBox(height: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(9),
                          ),
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 12,
                          ),
                        ),
                        onPressed: () async {
                          await submitform();
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => MyApp()),
                          );
                        },
                        child: Text("Update"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
