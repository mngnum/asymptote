include "transforms/base.asy";

// Настройки отображения
include "pens.asy";
include "default.asy";

import three;
import graph3;

currentlight = nolight;
currentpen = surface_blue;

settings.render = 10;
unitsize(1cm);

currentpicture.keepAspect=true;
real arrow_size = 5;

// Построение плоскости по прямой и направлению
triple v = Z;
triple p = X;
Line L1 = Line_from_dir_and_point(v, p);
Plane P1 = Plane(L=L1.normalize(), u=Y);
Plane P2 = Plane(L=L1.normalize(), u=Vec4(Z, 2));

for(int i=0; i<=8; ++i) {
  P1.rotate(Z, pi/3);
  L1.rotate(Z, pi/3);
  draw(P1, meshpen=line_norm);
  draw_nuv(P1);
  draw(L1);
}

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