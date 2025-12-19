
import 'package:flutter/widgets.dart';

import '../data/services/network_caller.dart';
import '../utils/urls.dart';

class EmailResetProvider extends ChangeNotifier {
  bool isResetting = false;

  Future<NetworkResponse> resetEmail({
    required String email,
  }) async {
    isResetting = true;
    notifyListeners();

    try {
      NetworkResponse response = await NetworkCaller.getRequest(
        Url.recoveryEmailUrl(email),
      );
      if (response.isSuccess) {
        return response;
      } else {
        return NetworkResponse(
          isSuccess: false,
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      return NetworkResponse(isSuccess: false, statusCode: -1);
    } finally {
      isResetting = false;
      notifyListeners();
    }
  }
}
