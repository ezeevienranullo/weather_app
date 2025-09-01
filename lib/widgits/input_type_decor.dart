

import 'package:flutter/material.dart';

InputDecoration buildInputDecoration({
  required String hintText,
  required String labelText,
}) {
  return InputDecoration(
    prefixIcon:Padding(
        padding: const EdgeInsets.all(16.0),
    ),
    hintText: hintText,
    labelText: labelText,
    errorStyle: TextStyle(color:Colors.red),
    labelStyle: TextStyle(color:Colors.black54),
    hintStyle: TextStyle(color:Colors.black26),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
  );
}

OutlineInputBorder myInputBorder() {
  //return type is OutlineInputBorder
  return OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(16)),
      borderSide: BorderSide(
        color: Colors.greenAccent,
        width: 1,
      ));
}

OutlineInputBorder errorBorder() {
  //return type is OutlineInputBorder
  return const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(16)),
      borderSide: BorderSide(
        color: Colors.red,
        width: 1,
      ));
}

OutlineInputBorder myFocusBorder() {
  return OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(16)),
      borderSide: BorderSide(
        color: Colors.blue,
        width: 1,
      ));
}
