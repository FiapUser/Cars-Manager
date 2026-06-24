import 'package:flut/functions/setget.dart';

int calc_seg(){
  int vt = 0;
  if (segGET() == "CE") {
    vt+=calc_seg_ce();
    print(segGET());
    print(vt);
  }
  if (segGET() == "SUV") {
    vt+=calc_seg_suv();
    print(segGET());
    print(vt);
  }
  if (segGET() == "CL") {
    vt+=calc_seg_cl();
    print(segGET());
    print(vt);
  }
  return vt;
}

int calc_seg_ce(){
  return valoraldtSET(120);
}

int calc_seg_suv(){
  return valoraldtSET(180);
}

int calc_seg_cl(){
  return valoraldtSET(300);
}

//----------------------------

int calc_check(){
  int vt = 0;
  if (valcheck_gpsGET() == true) {
    vt+=calc_check_gps();
  }
  if (valcheck_segGET() == true) {
    vt+=calc_check_seg();
  }
  return vt;
}

int calc_check_gps(){
  return valoraldtSET(40);
}

int calc_check_seg(){
  return valoraldtSET(15);
}

int calc_swi(){
  return valoraldtSET(100);
}

//----------------------------------------

int calc(){
  int res = 0;

  int s = calc_seg();
  int ch = calc_check();

  int cf = s + ch;
  double vl = valsliGET();
  int vs = vl.toInt();

  int tot = cf * vs;
  res+=tot;
  
  if (valswiGET() == true) {
    res+= 100;
  }
  return res;
}