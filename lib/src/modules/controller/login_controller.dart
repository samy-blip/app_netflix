import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/modules/model/login_model.dart';

class LoginController extends ChangeNotifier {

  bool rememberMe = false;
  bool isLoading = false;
  String? errorMessage;

  Future<bool> login({
    required String email,
    required String password,
  }) async {

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {

      final model = LoginModal(
        email: email,
        password: password,
        rememberMe: rememberMe,
      );

      if (!model.isValid) {
        throw Exception(
          'Informe email e senha com o mínimo de 8 caracteres.',
        );
      }

      await Future.delayed(
        const Duration(seconds: 1),
      );

      isLoading = false;
      notifyListeners();

      return true;

    } catch (e) {

      isLoading = false;

      errorMessage = e
          .toString()
          .replaceAll('Exception: ', '');

      notifyListeners();

      return false;
    }
  }
}