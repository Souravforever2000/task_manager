part of 'task_bloc.dart';

@immutable
abstract class TaskEvent {}

class FetchTasks extends TaskEvent {}

class ToggleTask extends TaskEvent {
  final int index;

  ToggleTask(this.index);
}

class AddTask extends TaskEvent {
  final String title;

  AddTask(this.title);
}
