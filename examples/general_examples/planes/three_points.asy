include "transforms/base";
import default;
import pens;

import graph3;

render=10;
unitsize(2cm);


Plane P = Plane(Z, -1);

surface sf = surface(graph(P.plane_as_rectangle(su=2.2, sv=3, p0=0.5(P.u+P.v)), join=Straight)--cycle);

triple PO = P.project((0.8, 0, 0));
triple P1 = PO + 1.2P.u;
triple P2 = PO + 1.2P.v + 0.8P.v;
triple P3 = PO + 1.2P.u + 1.8P.v;
// triple P2 = 
// triple P3 = 

dot(PO, L=Label(s="$P$", align=NW));
dot(P1, L=Label(s="$P_1$", align=NE));
dot(P2, L=Label(s="$P_2$", align=NE));
dot(P3, L=Label(s="$P_3$", align=NE));

draw(
  g=PO--P1,
  arrow=Arrow3(size=2mm)
);
draw(
  g=PO--P2,
  arrow=Arrow3(size=2mm)
);
draw(
  g=PO--P3,
  arrow=Arrow3(size=2mm)
);

draw(s=sf, nu=1, nv=1,
  surfacepen=surface_grey,
  meshpen=line_norm, light=nolight
);