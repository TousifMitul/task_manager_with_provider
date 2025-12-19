
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_with_provider/ui/widgets/snackbar.dart';
import '../../data/models/task_model.dart';
import '../../data/services/network_caller.dart';
import '../../providers/cancelled_task_provider.dart';
import '../../providers/completed_task_provider.dart';
import '../../providers/edit_task_provider.dart';
import '../../providers/new_task_provider.dart';
import '../../providers/progress_task_provider.dart';
import '../../providers/task_count_provider.dart';
import '../../providers/task_delete_provider.dart';

class TaskCard extends StatefulWidget {
  final TaskModel task;
  const TaskCard({super.key, required this.task});

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.hardEdge,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        tileColor: colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),
        title: Text(widget.task.title, style: textTheme.titleMedium),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              widget.task.description,
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.secondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.task.createdDate,
              style: textTheme.titleSmall?.copyWith(
                color: Colors.black54,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  side: BorderSide.none,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  backgroundColor: getColorByStatus(widget.task.status),
                  label: Text(
                    widget.task.status,
                    style: textTheme.bodySmall?.copyWith(color: Colors.white),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: _showStatusUpdateModal,
                      icon: Icon(Icons.edit_note_outlined),
                      color: colorScheme.primary,
                    ),
                    Consumer<TaskDeleteProvider>(
                      builder: (context, provider, child) {
                        return Visibility(
                          replacement: CircularProgressIndicator(),
                          visible: provider.isDeleting == false,
                          child: IconButton(
                            onPressed: () {
                              deleteTask(widget.task.id);
                            },
                            icon: const Icon(Icons.delete_outline),
                            color: Colors.red,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  _showStatusUpdateModal() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Update status"),
          content: ListTileTheme(
            data: ListTileThemeData(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              tileColor: ColorScheme.of(context).primary.withAlpha(50),
              titleTextStyle: TextStyle(
                fontWeight: FontWeight.normal,
                color: Colors.black,
              ),
            ),
            child: Consumer<EditTaskProvider>(
              builder: (context, EditTaskProvider provider, child) {
                return Column(
                  spacing: 5,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      onTap: () async {
                        await provider
                            .editTask(id: widget.task.id, status: "New")
                            .then((value) => Navigator.pop(context));
                        _refresh();
                      },
                      title: Text("New"),
                      trailing:
                      provider.isEditing && provider.isUpdating == "New"
                          ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : _isCurrentStatus("New")
                          ? const Icon(Icons.done)
                          : null,
                    ),
                    ListTile(
                      onTap: () async {
                        provider
                            .editTask(id: widget.task.id, status: "Completed")
                            .then((value) => Navigator.pop(context));
                        _refresh();
                      },
                      title: Text("Completed"),
                      trailing:
                      provider.isEditing &&
                          provider.isUpdating == "Completed"
                          ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : _isCurrentStatus("Completed")
                          ? const Icon(Icons.done)
                          : null,
                    ),
                    ListTile(
                      onTap: () async {
                        await provider
                            .editTask(id: widget.task.id, status: "Cancelled")
                            .then((value) => Navigator.pop(context));
                        _refresh();
                      },
                      title: Text("Cancelled"),
                      trailing:
                      provider.isEditing &&
                          provider.isUpdating == "Cancelled"
                          ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : _isCurrentStatus("Cancelled")
                          ? const Icon(Icons.done)
                          : null,
                    ),
                    ListTile(
                      onTap: () async {
                        await provider
                            .editTask(id: widget.task.id, status: "Progress")
                            .then((value) => Navigator.pop(context));
                        _refresh();
                      },
                      title: Text("Progress"),
                      trailing:
                      provider.isEditing &&
                          provider.isUpdating == "Progress"
                          ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                          : _isCurrentStatus("Progress")
                          ? const Icon(Icons.done)
                          : null,
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  bool _isCurrentStatus(String status) {
    return widget.task.status == status;
  }


  Future<void> deleteTask(id) async {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text("Delete Task"),
          content: Text("Do you want to delete ${widget.task.title} ?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            Consumer<TaskDeleteProvider>(
              builder: (context, provider, child) {
                return Visibility(
                  replacement: CircularProgressIndicator(),
                  visible: provider.isDeleting == false,
                  child: FilledButton(
                    style: FilledButton.styleFrom(maximumSize: Size(140, 45)),
                    onPressed: () async {
                      NetworkResponse response = await provider.deleteTask(
                        id: id,
                      );
                      if (response.isSuccess) {
                        snackbar(context, "Task deleted");
                        Navigator.pop(context);
                        _refresh();
                      } else {
                        snackbar(context, "${response.body}");
                        Navigator.pop(context);
                      }
                    },
                    child: Text("Confirm"),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  void _refresh() {
    context.read<NewTaskProvider>().getNewTasks();
    context.read<CompletedTaskProvider>().getCompletedTasks();
    context.read<CancelledTaskProvider>().getCancelledTask();
    context.read<ProgressTaskProvider>().getProgressTasks();
    context.read<TaskCountProvider>().getTaskCounts();
  }

  Color getColorByStatus(String status) {
    if (status == "New") {
      return Colors.blueAccent.withAlpha(700);
    } else if (status == "Completed") {
      return ColorScheme.of(context).primary.withAlpha(700);
    } else if (status == "Cancelled") {
      return Colors.redAccent.withAlpha(700);
    } else if (status == "Cancelled") {
      return Colors.redAccent.withAlpha(700);
    } else {
      return Colors.deepOrange.withAlpha(700);
    }
  }
}
