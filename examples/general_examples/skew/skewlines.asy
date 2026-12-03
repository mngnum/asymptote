include "transforms/base.asy";
import three;
locale("ru_RU.UTF-8");
include "default.asy";
include "pens.asy";

unitsize(2cm);

// Рисуем скрещивающиеся прямые
/*
  Для этого сперва создаем одну прямую, а потом
  ее поворачиваем вокруг некоторой оси, проходящей через точку
  прямой и переносим параллельным переносом куда нибудь вниз или вверх
*/

// Возьмем ось Ox
Line L1 = Line_from_dir_and_point(v=X, po=(0, 0, 0));
Line L2 = L1.copy();

L1.translate(-0.5Y);
L2.rotate(a=Z, theta=pi/2+pi/3).translate(t=1.5Z);

Line L3 = L1.copy();


// Плоскость которая получается, если совместить скрещивающиеся прямые
Plane PL = Plane(L2, L1.v).normalize_in_place();

triple[] P = common_perpendicular(L1, L2);

write(moment(L1, L2));
write(cross(L1.v, L2.v));
write(P[1] - P[0]);
L3.translate(P[1] - P[0]);

// Оси координат
// draw(Ox(), start=-2, end=2, p=0.25+red);
// draw(Oy(), start=-2, end=2, p=0.25+green);
// draw(Oz(), start=0, end=2, p=0.25+blue);

// Рисуем плоскость Oxy
// draw(Oxy(), su=3, sv=3, surfacepen=oxy_red);
// draw(Oxz(), su=1, sv=1, surfacepen=oxz_green);
// draw(Oyz(), su=1, sv=1, surfacepen=oyz_blue);

draw(PL, su=2, sv=4,   surfacepen=paleblue+opacity(.5),
  meshpen=black+0.5bp, light=nolight);

draw(P[0] -- P[1], arrow=Arrow3(size=5));

draw(L1, start=-2, end=2, p=Zaffre);
draw(L2, start=-2, end=2, p=HollywoodCerise);
draw(L3, start=-2, end=2, p=Zaffre);