include "transforms/base";
import default;
import pens;

import graph3;

render=10;
unitsize(2cm);


Plane P = Plane(Z, 0);

surface sf = surface(graph(P.plane_as_rectangle(su=2, sv=2), join=Straight)--cycle);

triple u = rodrigues(a=P.n, p=P.u, theta=radians(0));
triple v = rodrigues(a=P.n, p=P.v, theta=radians(-20));
triple Po = 0.5X - 0.5Y;
triple PO = P.project(Po);

draw(
  g=PO--PO+u,
  arrow=Arrow3(size=2mm),
  p=heavyred
);
draw(
  g=PO--PO+v,
  arrow=Arrow3(size=2mm),
  L=Label(s="$\vb{v}$", align=NW),
  p=deepgreen
);

draw(s=sf, nu=1, nv=1,
  surfacepen=surface_grey,
  meshpen=line_norm, light=nolight
);

triple PPu = PO+1.2u;
triple PPv = PO+1.3v;
triple PP = PPu + PPv;

draw(PO+u -- PPu, p=solid);
draw(PO+v -- PPv, p=solid);
draw(PPu--PP, p=dotted);
draw(PPv--PP, p=dotted);

dot(PPu, p=2bp+black);
dot(PPv, p=2bp+black);
dot(PP, p=2bp+black, L=Label("$P$", align=NE));

label(position=PO+0.8P.u+0.1P.n-0.4P.v, L=Label("$\vb{u}$", p=heavyred));
label(position=-0.5P.u-0.9P.v+0.1P.n, L=Label("$\pi$"));