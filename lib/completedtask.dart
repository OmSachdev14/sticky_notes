import 'package:flutter/material.dart';

class Completed_Task extends StatelessWidget {
  final List taskcompletelist;
  const Completed_Task({super.key, required this.taskcompletelist});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: const Color(0xFF0D7DDA),
        iconTheme: const IconThemeData(color: Colors.white),
        titleSpacing: 0,
        title: const Text(
          "Completed Tasks",
          style: TextStyle(color: Colors.white, fontSize: 28),
        ),
      ),
      body: ListView.builder(
        itemCount: taskcompletelist.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
            child: Card(
              color: Colors.green,
              child: Container(
                margin: const EdgeInsets.all(8),
                child: Text(
                  taskcompletelist[index],
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
