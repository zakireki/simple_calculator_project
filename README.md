# To-Do List App

A simple to-do list app built with Flutter while learning the framework.

## Features

- Add new tasks (empty tasks are rejected)
- Two screens (add page and to-do page) with named routes
- Mark tasks as done with a checkbox
- Each task is a `Task` object, so its done state stays with it
- Tasks are shared between screens through a single `ListTo` object

## Screenshots

_Add screenshots here (put the images in a `screenshots/` folder)._

## Built With

**Used:**

- Flutter and Dart
- Widgets: `Scaffold`, `AppBar`, `SafeArea`, `Column`, `SingleChildScrollView`, `TextField`, `CheckboxListTile`, `FloatingActionButton`, `ElevatedButton`
- `StatefulWidget` and `setState` for state
- `TextEditingController` to read the input
- Named routes with `Navigator.pushNamed`
- Classes (`Task`, `ListTo`) to separate data from UI
- VS Code, Git and GitHub

**Planned:**

- [`shared_preferences`](https://pub.dev/packages/shared_preferences) to save tasks

## Getting Started

Requirements: [Flutter SDK](https://docs.flutter.dev/get-started/install)

```bash
git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git
cd YOUR_REPO
flutter pub get
flutter run
```

If you use [FVM](https://fvm.app):

```bash
fvm install
fvm flutter pub get
fvm flutter run
```

## Project Structure

```
lib/
  main.dart               # app entry point and routes
  models/
    task.dart             # Task class (title + isDone)
  services/
    list_to.dart          # holds and manages the list of tasks
  pages/
    add_page.dart         # screen to add a task
    to_do_page.dart       # screen that shows the tasks
  widgets/
    check_box.dart        # a single task row with a checkbox
```

## Roadmap

- [ ] Delete completed tasks
- [ ] Save tasks with `shared_preferences`
- [ ] Save the done state of each task

## Author

Rekik Mohamed Zakaria
