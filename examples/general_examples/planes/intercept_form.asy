include "transforms/base";
import default;
import pens;

import graph3;

render=10;
unitsize(2cm);


Plane P = Plane(X, Y, Z);
guide3 g = X--Y--Z--cycle;
surface sf = surface(g);

triple O = (0, 0, 0);
triple PO = P.project((0.8, 0, 0));
triple P1 = PO + 1.2P.u;
triple P2 = PO + 1.2P.v + 0.8P.v;
triple P3 = PO + 1.2P.u + 1.8P.v;
// triple P2 = 
// triple P3 = 



draw(O--1.5X, L=Label(s="$x$", position=EndPoint), arrow=Arrow3(size=3bp));
draw(O--1.5Y, L=Label(s="$y$", position=EndPoint), arrow=Arrow3(size=3bp));
draw(O--1.5Z, L=Label(s="$z$", position=EndPoint), arrow=Arrow3(size=3bp));

draw(s=sf, nu=1, nv=1,
  surfacepen=surface_grey,
  meshpen=line_norm, light=nolight
);
draw(g);

surface sf = surface(graph(P.plane_as_rectangle(su=1.5, sv=1.5), join=Straight)--cycle);

draw(s=sf, nu=1, nv=1,
  surfacepen=surface_grey,
  meshpen=invisible, light=nolight
);

dot(v=X, p=2bp+black, L=Label(s="$P_1$", align=NW, position=EndPoint));
dot(v=Y, p=2bp+black, L=Label(s="$P_2$", align=NE, position=EndPoint));
dot(v=Z, p=2bp+black, L=Label(s="$P_3$", align=NE, position=EndPoint));