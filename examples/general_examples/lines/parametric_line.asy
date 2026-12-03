include "transforms/base.asy";

import default;
import pens;

import graph3;
import three;

unitsize(2cm);
render=7;

triple O = (0, 0, 0);


Plane OXY = Plane(Z, 0).rotate(-pi/2);
Vec4 Q0 = Vec4(0.9(X+Y), 1);
Line l = Line_from_dir_and_point(v=dir(longitude=80, colatitude=30), po=Q0);
Vec4 P0 = l.get_point(2);


surface oxy_sf = surface(graph(OXY.plane_as_rectangle(su=2, sv=2, p0=OXY.u+OXY.v))--cycle);

draw(s=oxy_sf, nu=1, nv=1,
  surfacepen=surface_grey,
  meshpen=line_thin, light=nolight
);


dot(v=P0, p=2bp+black, L=Label(s="$P_0$", align=NW));
dot(v=Q0, p=3bp+black, L=Label(s="$Q_0$", align=NW));

draw(l.get_point(-1.5)--l.get_point(3), p=0.5bp+black, arrow=Arrow3(size=5bp, position=Relative(0.7)), L=Label(s="$l$", position=Relative(0.95)));
draw(O--(triple)P0, L=Label("$\vb{p}_0$", align=NW));

draw(O--(triple)Q0);

// draw_nuv(OXY);

draw(O--2X, arrow=Arrow3(size=3bp), p=pox, L=Label(s="$x$", position=EndPoint));
draw(O--2Y, arrow=Arrow3(size=3bp), p=poy, L=Label(s="$y$", position=EndPoint));
draw(O--2Z, arrow=Arrow3(size=3bp), p=poz, L=Label(s="$z$", position=EndPoint));