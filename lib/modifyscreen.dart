import 'package:flutter/material.dart';

class ModifyTask extends StatefulWidget {
  final String modifytask;
  const ModifyTask({super.key, required this.modifytask});

  @override
  State<ModifyTask> createState() => _ModifyTaskState();
}

class _ModifyTaskState extends State<ModifyTask> {
  late final TextEditingController _taskController;

  @override
  void initState() {
    super.initState();
    _taskController = TextEditingController(text: widget.modifytask);
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: const Color(0xFF0D7DDA),
        foregroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.white, size: 35),
        titleSpacing: 0,
        title: const Text(
          "Modify Task",
          style: TextStyle(color: Colors.white, fontSize: 32),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 100),
            child: TextFormField(
              style: const TextStyle(fontSize: 18),
              maxLines: null,
              keyboardType: TextInputType.multiline,
              textCapitalization: TextCapitalization.sentences,
              controller: _taskController,
              decoration: InputDecoration(
                labelText: "Task Description",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.blueAccent,
                    width: 2.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Colors.blueAccent,
                    width: 2.5,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 50,
            width: 400,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.blueAccent),
              ),
              onPressed: () {
                Navigator.pop(context, _taskController.text);
              },
              child: const Text(
                "Save",
                style: TextStyle(color: Colors.white, fontSize: 35),
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 50,
            width: 400,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.red),
              ),
              onPressed: () {
                Navigator.pop(context, "__DELETE__");
              },
              child: const Text(
                "Delete",
                style: TextStyle(color: Colors.white, fontSize: 35),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
