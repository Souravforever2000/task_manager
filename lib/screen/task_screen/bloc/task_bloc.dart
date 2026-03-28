import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../service/task_api_service.dart';
import '../model/task_model.dart';

part 'task_event.dart';

part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskApiService apiService;

  TaskBloc(this.apiService) : super(TaskInitial()) {
    on<FetchTasks>(_onFetchTasks);
    on<ToggleTask>(_onToggleTask);
    on<AddTask>(_onAddTask);
  }

  List<Task> taskList = [];

  Future<void> _onFetchTasks(FetchTasks event, Emitter<TaskState> emit) async {
    emit(TaskLoading());

    final response = await TaskApiService.fetchTasks();

    if (response == null) {
      emit(TaskError("No response from server"));
      return;
    }
    if (response.statusCode == 200) {
      try {
        List data = response.data;

        taskList = data.map((e) => Task.fromJson(e)).toList();

        emit(TaskLoaded(List.from(taskList)));
      } catch (e) {
        emit(TaskError("Parsing error"));
      }
    } else {
      emit(TaskError("Error: ${response.statusCode}"));
    }
  }

  void _onToggleTask(ToggleTask event, Emitter<TaskState> emit) {
    taskList[event.index].completed = !taskList[event.index].completed;

    emit(TaskLoaded(List.from(taskList)));
  }

  void _onAddTask(AddTask event, Emitter<TaskState> emit) {
    final newTask = Task(
      id: taskList.length + 1,
      title: event.title,
      completed: false,
    );

    taskList.insert(0, newTask);

    emit(TaskLoaded(List.from(taskList)));
  }
}
