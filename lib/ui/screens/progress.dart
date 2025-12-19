
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/task_model.dart';
import '../../providers/progress_task_provider.dart';
import '../../providers/task_count_provider.dart';
import '../widgets/background.dart';
import '../widgets/circular_progress.dart';
import '../widgets/task_card.dart';

class ProgressingTaskScreen extends StatefulWidget {
  const ProgressingTaskScreen({super.key});

  @override
  State<ProgressingTaskScreen> createState() => _ProgressingTaskScreenState();
}

class _ProgressingTaskScreenState extends State<ProgressingTaskScreen> {
  @override
  void initState() {
    Future.microtask(() {
      if (mounted) {
        context.read<ProgressTaskProvider>().getProgressTasks();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Center(
          child: RefreshIndicator(
            onRefresh: () async {
              context.read<ProgressTaskProvider>().getProgressTasks();
              context.read<TaskCountProvider>().getTaskCounts();
            },
            child: Consumer<ProgressTaskProvider>(
              builder: (context, ProgressTaskProvider provider, child) {
                if (provider.isLoading) {
                  return CenteredCircularProgress();
                } else if (provider.errorMessage != null) {
                  return Center(child: Text(provider.errorMessage.toString()));
                } else if (provider.progressTasks.isEmpty) {
                  return Center(child: Text("No Task found"));
                } else {
                  return ListView.builder(
                    itemCount: provider.progressTasks.length,
                    padding: EdgeInsets.all(10),
                    itemBuilder: (context, index) {
                      TaskModel task = provider.progressTasks[index];
                      return TaskCard(
                        task: task,
                      );
                    },
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
