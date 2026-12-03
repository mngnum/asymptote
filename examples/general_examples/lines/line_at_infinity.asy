include "transforms/base.asy";

import default;
import pens;

import graph3;
import three;

// Рисунок иллюстрирует пример параллельного переноса прямой в бесконечность по направлению радиус-вектора одной из точек прямой

unitsize(2cm);
render=7;

Vec4 O = Vec4(0, 0, 0, 1);

Vec4 P1 = Vec4(-0.7, 0, 0, 1);
Vec4 P2 = Vec4(-Y, 0);


Line l = Line(P1, P2);

triple P = l.get_point(-0.2);

Plane OXY = Plane(p=O, L=l).normalize_in_place();

surface oxy_sf = surface(graph(OXY.plane_as_rectangle(su=2, sv=2, p0=0.5OXY.v))--cycle);

draw(s=oxy_sf, nu=1, nv=1,
  surfacepen=surface_grey,
  meshpen=line_thin, light=nolight
);

draw(l.get_point(-0.9)--l.get_point(0.8), L=Label(s="$\vb{v}$", align=N, position=Relative(0.7)), arrow=Arrow3(size=3bp, position=Relative(0.8)));

draw((triple)O--P, arrow=Arrow3(size=3bp));
draw((triple)O--(triple)(O+l.v), arrow=Arrow3(size=3bp), L=Label(s="$\vb{v}$", align=N, position=Relative(0.6)));
draw((triple)O--(triple)(O+cross(P, l.v)), arrow=Arrow3(size=3bp), L=Label(s="$\vb{p}\times\vb{v}$", position=EndPoint));

dot(v=O);

label(L=Label("$\vb{p}$"), position=0.1P+0.5OXY.u+0.1OXY.n);
label(L=Label("$\pi$"), position=(-1, 1, 0.1));

// draw_nuv(OXY);