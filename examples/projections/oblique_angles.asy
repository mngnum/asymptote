include "default.asy";
include "pens.asy";
locale("ru_RU.UTF-8");

unitsize(15mm);

import geometry;
import markers;

real vartheta = 30;
pair O = (0, 0);
pair P = (0, 1);
pair Pp = (P.y/Tan(vartheta), 0);


line l1 = line(P, Pp);
line l2 = parallel(M=O, l=l1);

dot(P, L=Label(s="$P$", align=SW));
dot(Pp, L=Label(s="$P'$", align=NE));
draw(l1, L=Label(s="$\vb{a}$", position=Relative(0.1), align=N), arrow=Arrow(arrowhead=DefaultHead, size=5bp, position=Relative(0.2)));
draw(l2, L=Label(s="$\vb{a}$", position=Relative(0.1), align=N), arrow=Arrow(arrowhead=DefaultHead, size=5bp, position=Relative(0.2)));

draw(1.0S--2N, arrow=Arrow(size=5), L=Label(s="$z$", position=Relative(0.95), align=W));
draw(1.5W--2.5E, arrow=Arrow(size=5), L=Label(s="$Oxy$", position=Relative(1), align=S));

label(position=O, L=Label(s="O", align=SW));

markangle(
  L=Label(s="$\vartheta$"),
  n=1,
  radius=-1cm,
  space=0.0,
  A=O,
  O=Pp,
  B=P,
  p=0.25+black,
  arrow=Arrow(size=5, filltype=NoFill)
);

markangle(
  L=Label(s="$\vartheta$"),
  n=1,
  radius=14mm,
  space=0.0,
  l1=l2,
  l2=Ox(),
  p=0.25+black,
  arrow=Arrow(size=5, filltype=NoFill)
);

markangle(
  L=Label(s="$\theta$"),
  n=1,
  radius=-5mm,
  space=0.0,
  A=P,
  O=O,
  B=curpoint(l2, 0.5),
  p=0.25+black,
  arrow=Arrow(size=5, filltype=NoFill)
);

markangle(
  L=Label(s="$\theta$"),
  n=1,
  radius=-5mm,
  space=0.0,
  A=(0, 2),
  O=P,
  B=curpoint(l1, 0.5),
  p=0.25+black,
  arrow=Arrow(size=5, filltype=NoFill)
);