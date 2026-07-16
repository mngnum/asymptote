include "transforms/lib.asy";
// Настройки отображения
include "pens.asy";
include "default.asy";

import three;
import graph3;

settings.render = 3;
unitsize(2cm);
// currentprojection=obliqueX;
currentpicture.keepAspect=true;

// Простой пример рисования плоскости

real arrow_size = 5;
// Плоскость: нормальный вектор и расстояние от начала координат
triple n = dir(colatitude=50, longitude=80);
real d = 2.0;

// Ортонормированная тройка векторов, формирующих на плоскости
// локальную правую систему координат
triple[] nuv = orthogonal_triple(n);
triple u = nuv[1];
triple v = nuv[2];

// Задаем плоскость в виде квадрата
guide3 pl = plane(u=u, v=v, O=-0.5(u+v));
// guide3 pl = 0.5(u+v) -- 0.5(u-v) -- -0.5(u+v) -- 0.5(-u+v) -- cycle;
// Увеличиваем ее в два раза и сдвигаем в местоположение
pl = shift(d*n)*scale3(2)*pl;
surface PL = surface(pl);

// draw(O -- d*n, arrow=Arrow3(size=arrow_size));
draw(s=PL, nu=1, nv=1,
  surfacepen=paleblue+opacity(.5),
  meshpen=black+0.5bp, light=nolight
);

// Рисуем ортогональную тройку
draw(d*n--d*n+u, p=heavyred, arrow=Arrow3(size=arrow_size));
draw(d*n--d*n+v, p=deepgreen, arrow=Arrow3(size=arrow_size));
draw(d*n--d*n+n, p=heavyblue, arrow=Arrow3(size=arrow_size));

// Рисуем плоскость Oxy
surface OXY = surface(
  scale3(3)*plane(u=X, v=Y, O=-0.5(X+Y))
);
draw(s=OXY, nu=1, nv=1,
  surfacepen=palered+opacity(.5),
  meshpen=black+0.5bp, light=nolight
);

xaxis3(
  pic=currentpicture, //L=Label("$x$", position=EndPoint),
  axis=YZZero, xmin=-2, xmax=3, p=0.5bp+heavyred, ticks=NoTicks3,
  arrow=Arrow3(size=arrow_size), above=false
);
yaxis3(
  pic=currentpicture, //L=Label("$y$", position=EndPoint),
  axis=YZZero, ymin=-2, ymax=3, p=0.5bp+deepgreen,
  ticks=NoTicks3, arrow=Arrow3(size=arrow_size), above=false
);
zaxis3(
  pic=currentpicture, //L=Label("$z$", position=EndPoint),
  axis=YZZero, zmin=-0.5, zmax=3, p=0.5bp+heavyblue,
  ticks=NoTicks3, arrow=Arrow3(size=arrow_size), above=false
);