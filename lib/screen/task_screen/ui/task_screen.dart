import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../component/task_tile.dart';
import '../../../service/task_api_service.dart';
import '../bloc/task_bloc.dart';

class TaskScreen extends StatelessWidget {
  TaskScreen({super.key});

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TaskBloc(TaskApiService())..add(FetchTasks()),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: const Text("Task Manager")),

            body: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller,
                          decoration: const InputDecoration(
                            hintText: "Enter new task",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),

                      ElevatedButton(
                        onPressed: () {
                          if (controller.text.isNotEmpty) {
                            context.read<TaskBloc>().add(
                              AddTask(controller.text),
                            );

                            controller.clear();
                          }
                        },
                        child: const Text("Add"),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: BlocBuilder<TaskBloc, TaskState>(
                    builder: (context, state) {
                      if (state is TaskLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is TaskLoaded) {
                        return ListView.builder(
                          itemCount: state.tasks.length,
                          itemBuilder: (context, index) {
                            final task = state.tasks[index];

                            return TaskTile(
                              task: task,
                              onToggle: () {
                                context.read<TaskBloc>().add(ToggleTask(index));
                              },
                            );
                          },
                        );
                      } else if (state is TaskError) {
                        return Center(child: Text(state.message));
                      }

                      return const SizedBox();
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
