include "transforms/base.asy";
include "default.asy";
include "pens";

import graph3;

render=10;
unitsize(1cm);

triple P = (1, 1, 1);

Plane[] Ps = {
  Plane(Z, 0),
  Plane(Z, 0).rotate(Y, pi/3).rotate(pi/2),
  Plane(Z, 0).rotate(Y, pi/6).rotate(pi/2)
};

// Задаем плоскость в виде прямоугольника
surface[] PLs;

for (Plane P : Ps) {
  PLs.push(surface(graph(P.plane_as_rectangle(su=1, sv=2), join=Straight)--cycle));
}

for (surface sf : PLs) {
  draw(s=sf, nu=1, nv=1,
    surfacepen=surface_grey,
    meshpen=black+0.5bp, light=nolight
  );
}

Line l = meet(Ps[0], Ps[2]);

draw(l.get_point(-0.5)--l.get_point(0.5));