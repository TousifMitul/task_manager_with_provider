
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/task_model.dart';
import '../../providers/cancelled_task_provider.dart';
import '../../providers/task_count_provider.dart';
import '../widgets/background.dart';
import '../widgets/circular_progress.dart';
import '../widgets/task_card.dart';


class CancelledTaskScreen extends StatefulWidget {
  const CancelledTaskScreen({super.key});

  @override
  State<CancelledTaskScreen> createState() => _CancelledTaskScreenState();
}

class _CancelledTaskScreenState extends State<CancelledTaskScreen> {
  @override
  void initState() {
    Future.microtask(() {
      if (mounted) {
        context.read<CancelledTaskProvider>().getCancelledTask();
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
              context.read<CancelledTaskProvider>().getCancelledTask();
              context.read<TaskCountProvider>().getTaskCounts();
            },
            child: Consumer<CancelledTaskProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return CenteredCircularProgress();
                } else if (provider.cancelledTasks.isEmpty) {
                  return Center(child: Text("Task not found"));
                } else if (provider.errorMessage != null) {
                  return Center(child: Text(provider.errorMessage.toString()));
                } else {
                  return ListView.builder(
                    itemCount: provider.cancelledTasks.length,
                    padding: EdgeInsets.all(10),
                    itemBuilder: (context, index) {
                      TaskModel task = provider.cancelledTasks[index];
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
