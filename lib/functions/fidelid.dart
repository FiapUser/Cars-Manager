import 'package:flut/functions/locacao.dart';
import 'package:flut/functions/setget.dart';

int desconto(){
  int res = 0;
  double sli = valsliGET();
  int fid = sli.toInt();

  if (fid >= 7) {
    int c = calc();
    res = ((5*c)/100).toInt();
  }else if (fid >= 15) {
    int c = calc();
    res = ((15*c)/100).toInt();
  }
  return res;
}