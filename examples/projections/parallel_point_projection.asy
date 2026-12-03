include "transforms/base.asy";

// Настройки отображения
include "pens.asy";
include "default.asy";
locale("ru_RU.UTF-8");

import three;
import graph3;

render = 10;
unitsize(2cm);
currentpicture.keepAspect=true;


real arrow_size = 2mm;

// Плоскость: нормальный вектор и расстояние от начала координат со знаком минус
// дополнительно мы ее вращаем вокруг нормали, чтобы ракурс обзора подстроить
Plane pl = Plane(
  n=dir(colatitude=0, longitude=0),
  d=-1.5
  ).rotate(theta=-pi/2);

// Проецируемая точка
triple P = 2pl.n+1pl.v;
// Центр проекции
triple Eye = 3pl.n - 0.2pl.v;
// Спроецированная точка
triple Pp = parallel_projection(n=pl.n, d=pl.d, a=(P-Eye), p=P);

// Задаем плоскость в виде прямоугольника
surface PL = surface(graph(pl.plane_as_rectangle(su=2, sv=3, p0=pl.v), join=Straight)--cycle);

draw(s=PL, nu=1, nv=1,
  surfacepen=paleblue+opacity(.8),
  meshpen=black+0.5bp, light=nolight
);

dot(P, p=heavyblue+1mm, L=Label("$P$", p=black, align=NE));
// dot(Eye, p=heavyred+1mm, L=Label("$E$", p=black, align=N));

dot(Pp, p=1.5mm+black, L=Label("$P'$", align=NE));
// draw(Pp--Pp+0.5pl.n, p=heavyblue, arrow=Arrow3(size=arrow_size), L=Label("$\vb{n}$"));

dot(O, L=Label("$O$"));

draw(Eye--Pp--Pp+0.5(P-Eye), p=dotted+grey);
draw(Eye--Eye+0.5(P-Eye), arrow=Arrow3(size=arrow_size), L=Label("$\vb{v}$", align=N));

// Оси координат
// draw(Ox(), start=-2, end=2, p=0.25+red);
// draw(Oy(), start=-2, end=2, p=0.25+green);
// draw(Oz(), start=0, end=2, p=0.25+blue);

// Рисуем ортогональную тройку
triple C = pl.project();
dot(C);
// draw(C--C+pl.u, p=heavyred, arrow=Arrow3(size=arrow_size));
// draw(C--C+pl.v, p=deepgreen, arrow=Arrow3(size=arrow_size));
draw(C--C+pl.n, p=heavyblue, arrow=Arrow3(size=arrow_size), L=Label("$\vb{n}$", align=E));


draw(O--P, p=0.3bp+black, arrow=Arrow3(size=arrow_size), L=Label("$\vb{p}$", position=Relative(0.35), align=E));
draw(O--Pp, p=0.3bp+black, arrow=Arrow3(size=arrow_size), L=Label("$\vb{p}'$"));
// draw(O--Eye, p=0.3bp+black, arrow=Arrow3(size=arrow_size), L=Label("$\vb{e}$", align=W, position=Relative(0.2)));
