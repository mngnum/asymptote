include "config.asy";

import three;
import graph3;

render = 10;
unitsize(2cm);
// currentprojection=obliqueX;
currentpicture.keepAspect=true;


// Стереографические координаты точки на сфере
triple sphere_to_plane(triple p) {
  return (p.x/(1 - p.z), p.y/(1 - p.z), 0);
}

// Точка на сфере, соответствующая точке на плоскости 
triple plane_to_sphere(pair p) {
  return (2p.x/(abs2(p)+1), 2p.y/(abs2(p)+1), (abs2(p) - 1)/(abs2(p) + 1));
}

// Рисуем единичную сферу
draw(
  s=rotate(v=Z, angle=70)*unitsphere,
  nu=3,
  nv=2,
  surfacepen=paleblue+opacity(.7),
  light=nolight,
  meshpen=0.1bp+black
);

// Рисуем плоскость Oxy
surface OXY = surface(
  plane(u=4X, v=4Y, O=-2X-2Y)
);
draw(
  s=OXY,
  nu=1,
  nv=1,
  surfacepen=paleblue+opacity(.5),
  meshpen=black+0.5bp,
  light=nolight
);

// Северный полюс
triple North = dir(colatitude=0, longitude=0);
dot(North, p=2bp+black, L=Label(s="$N(0, 0, 1)$", align=NE));
// draw(O--North, arrow=Arrow3(size=3));

// Северный полюс и точка
triple P = dir(colatitude=55, longitude=70);
triple P_xy = sphere_to_plane(P);
triple v = P - North;

dot(P, p=2bp+black, L=Label(s="$P(x, y, z)$", align=NE));
dot(P_xy, p=2bp+black, L=Label(s="$P^\prime$", align=2N));

draw(O--P, arrow=Arrow3(size=3));
draw(North-v -- P_xy);

draw(P_xy--(P_xy.x, 0, 0), p=0.25+black+dashed);
draw(P_xy--(0, P_xy.y, 0), p=0.25+black+dashed);
dot(v=(P_xy.x, 0, 0), p=2bp+black, L=Label(s="$u$", align=N));
dot(v=(0, P_xy.y, 0), p=2bp+black, L=Label(s="$v$", align=N));

real arrow_size = 5;
xaxis3(
  pic=currentpicture, L=Label("$x$", position=EndPoint),
  axis=YZZero, xmin=-2, xmax=2.5, p=0.5bp+heavyred, ticks=NoTicks3,
  arrow=Arrow3(size=arrow_size), above=false
);
yaxis3(
  pic=currentpicture, L=Label("$y$", position=EndPoint),
  axis=YZZero, ymin=-2, ymax=2.5, p=0.5bp+deepgreen,
  ticks=NoTicks3, arrow=Arrow3(size=arrow_size), above=false
);
zaxis3(
  pic=currentpicture, L=Label("$z$", position=EndPoint),
  axis=YZZero, zmin=-1.5, zmax=2, p=0.5bp+heavyblue,
  ticks=NoTicks3, arrow=Arrow3(size=arrow_size), above=false
);