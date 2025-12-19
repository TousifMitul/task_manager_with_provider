
import 'package:flutter/material.dart';
import '../data/models/task_model.dart';
import '../data/services/network_caller.dart';
import '../utils/urls.dart';

class CancelledTaskProvider extends ChangeNotifier {
  bool isLoading = false;
  List<TaskModel> cancelledTasks = [];
  String? errorMessage;

  Future<void> getCancelledTask() async {
    isLoading = true;
    notifyListeners();

    try {
      NetworkResponse response = await NetworkCaller.getRequest(
        Url.cancelTaskUrl,
      );
      if (response.isSuccess) {
        errorMessage = null;
        cancelledTasks.clear();
        List<dynamic> list = response.body["data"];
        for (var t in list) {
          cancelledTasks.add(TaskModel.fromJson(t));
        }
      }
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
