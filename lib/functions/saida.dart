import 'package:flut/functions/fidelid.dart';
import 'package:flut/functions/locacao.dart';
import 'package:flut/functions/setget.dart';

String sg = segGET();
String ve = "";

double sli = valsliGET();

String out_Seguro(){
  String res = "";

  if (valcheck_segGET() == true) {
    res = "Sim, tem seguro!";
  }else{
    res = "Não, não tem seguro!";
  }
  return res;
}

String out_Gps(){
  String res = "";

  if (valcheck_gpsGET() == true) {
    res = "Sim, tem GPS!";
  }else{
    res = "Não, não tem GPS!";
  }
  return res;
}

String out_Motorista(){
  String res = "";

  if (valswiGET() == true) {
    res = "Sim, tem Motorista Adicional!";
  }else{
    res = "Não, não tem Motorista Adicional!";
  }
  return res;
}

int out_QuantDias(){
  double sli = valsliGET();
  int qd = sli.toInt();
  return qd;
}

int out_ValorFinal(){
  int vt = calc();
  int des = desconto();
  int res = vt - des;
  return res;
}