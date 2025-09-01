import 'package:flutter/material.dart';


class DialogAlert {
  void alert(
      context, {
        required String title,
        required String body,
        required String buttonTitle,
        String? cancelButtonText,
        Function? onButtonPressed,
        Function? onCancelPressed,
      }) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(title, style: TextStyle(color: Colors.black,fontSize: 16.0),),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
               Text(body, style: TextStyle(color: Colors.grey,),),
              ],
            ),
          ),
          actions: <Widget>[
            if (cancelButtonText != null)
              TextButton(
                child: Text(cancelButtonText, style: TextStyle(color: Colors.red,),),
                onPressed: () {
                  Navigator.of(dialogContext, rootNavigator: true).pop();
                  if(onCancelPressed != null) {
                    onCancelPressed();
                  }
                },
              ),
            TextButton(
              child: Text(buttonTitle, style: TextStyle(color: Colors.green,),),
              onPressed: () {
                Navigator.of(dialogContext,rootNavigator: true).pop();
                if (onButtonPressed != null) onButtonPressed();
              },
            ),
          ],
        );
      },
    );
  }
}
