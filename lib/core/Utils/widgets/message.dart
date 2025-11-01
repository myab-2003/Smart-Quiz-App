import 'package:flutter/material.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

void message(
  BuildContext context, {
  required String message, 
  required Color color, 
}) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    showTopSnackBar(
      Overlay.of(context),
      CustomSnackBar.info(
        message: message, 
        backgroundColor: color, 
      ),
    );
  });
}
