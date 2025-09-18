📝 Sticky Notes - A Simple To-Do List App
A clean, simple, and persistent To-Do list application built with Flutter. This app provides a straightforward way for users to manage their daily tasks, from adding and modifying to marking them as complete and deleting them. All data is saved locally on the device using SharedPreferences, ensuring that your tasks are always there when you come back.

This project was developed as a hands-on learning experience to master the fundamentals of Flutter, including state management, navigation, and local data persistence.

Here's a glimpse of the app in action.



https://github.com/user-attachments/assets/f065a9a9-e0a6-4bfd-925a-802466d3883d



✨ Features
Add Tasks: Quickly add new tasks with a multi-line description.

Modify & Delete: Long-press any task to open a screen where you can edit its content or delete it permanently.

Mark as Complete: Tap the checkbox to mark a task as complete. Completed tasks are automatically moved to the bottom of the list and styled with a strikethrough.

Persistent Storage: Your task list is saved locally using SharedPreferences, so your data is safe even after closing the app.

Completed Tasks View: Navigate to a separate screen to see a clean list of all your completed tasks.

Clean, Responsive UI: A simple and intuitive user interface that works smoothly across different screen sizes.

📂 Project Structure
The repository is structured to be clean and maintainable:

lib/
├── add_task.dart         # Screen for adding a new task
├── completedtask.dart    # Screen to display completed tasks
├── home_screen.dart      # The main screen with the task list
├── main.dart             # The entry point of the application
└── modifyscreen.dart     # Screen for modifying or deleting a task

🎓 Learning Objectives Achieved
This project successfully demonstrates the following core concepts of mobile app development with Flutter:

State Management: Using StatefulWidget and setState to manage the UI state.

Navigation: Navigating between multiple screens and passing data back and forth using Navigator.push and Navigator.pop.

Local Data Persistence: Saving and loading user data with the shared_preferences package.

UI/UX Design: Creating a clean and user-friendly interface with widgets like Scaffold, ListView.builder, CheckboxListTile, and FloatingActionButton.

Data Serialization: Converting custom Dart objects (Task) to and from JSON for storage.
