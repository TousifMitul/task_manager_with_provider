
import 'package:flutter/widgets.dart';

import '../data/services/network_caller.dart';
import '../utils/urls.dart';

class OtpPinVerificationProvider extends ChangeNotifier {
  bool isVerifying = false;

  Future<NetworkResponse> sendOTP({
    required String email,
    required String code,
  }) async {
    isVerifying = true;
    notifyListeners();

    try {
      NetworkResponse response = await NetworkCaller.getRequest(
        Url.verifyOtpUrl(email, code),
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
      isVerifying = false;
      notifyListeners();
    }
  }
}
