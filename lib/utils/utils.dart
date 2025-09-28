import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Utils {
  static double returnNumericValueOrZero(String? value) {
    if (value == null || value == '') {
      return 0;
    }

    return double.parse(value);
  }

  static int returnNumberValueOrZero(int? value) {
    if (value == null) {
      return 0;
    }

    return value;
  }

  static String priceToCurrency(double price) {
    NumberFormat numberFormat = NumberFormat.simpleCurrency(locale: 'pt_BR');

    return numberFormat.format(price);
  }

  static void showSnackbar(context, String message, int status) {
    var snackbar = SnackBar(
      duration: const Duration(seconds: 1),
      behavior: SnackBarBehavior.floating,
      content: Text(message),
      backgroundColor: status == 1
          ? Colors.green[700]
          : status == 0
              ? Colors.red[800]
              : Colors.amber[700],
      action: SnackBarAction(
        label: "Fechar",
        onPressed: () => SnackBarClosedReason.hide,
        textColor: Colors.white,
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackbar);
  }
}
