import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

void showLoadingDialog(BuildContext context) {
  AwesomeDialog(
    context: context,
    dismissOnBackKeyPress: false,
    dismissOnTouchOutside: false,
    dialogType: DialogType.noHeader,
    body: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SpinKitWaveSpinner(color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 12),
        const Text('Deleting...'),
      ],
    ),
  ).show();
}
