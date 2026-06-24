import 'package:flut/functions/saida.dart';
import 'package:flut/functions/setget.dart';
import 'package:flutter/material.dart';

void catColor(){
  if (out_ValorFinal() < 1000) {
    colorSET(Colors.amber[900]!);
  }else if (out_ValorFinal() > 1001 && out_ValorFinal() < 3000) {
    colorSET(Colors.blueGrey[600]!);
  }else if (out_ValorFinal() > 3001 && out_ValorFinal() < 5000) {
    colorSET(Colors.yellow[600]!);
  }else if (out_ValorFinal() > 5000) {
    colorSET(Colors.grey[400]!);
  }
}

String catText(){
  String text = "";
  
  if (out_ValorFinal() < 1000) {
    text="Cliente Cobre";
  }else if (out_ValorFinal() > 1001 && out_ValorFinal() < 3000) {
    text="Cliente Prata";
  }else if (out_ValorFinal() > 3001 && out_ValorFinal() < 5000) {
    text="Cliente Ouro";
  }else if (out_ValorFinal() > 5000) {
    text="Cliente Platinum";
  }

  return text;
}