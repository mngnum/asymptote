include "transforms/base.asy";
include "default.asy";
include "pens";

import graph3;

render=10;
unitsize(1cm);

triple P = (1, 1, 1);

Plane[] Ps = {
  Plane(Z, 0).rotate(Y, -pi/6).rotate(pi/2).translate(0.4),
  Plane(Z, 0).rotate(Y, pi/2).rotate(pi/2).translate(0.4),
  Plane(Z, 0).rotate(Y, pi/6).rotate(pi/2).translate(-0.4),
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

Line l1 = meet(Ps[0], Ps[1]);
Line l2 = meet(Ps[1], Ps[2]);
Line l3 = meet(Ps[0], Ps[2]);

draw(l1.get_point(-0.5)--l1.get_point(0.5));
draw(l2.get_point(-0.5)--l2.get_point(0.5));
draw(l3.get_point(-0.5)--l3.get_point(0.5));