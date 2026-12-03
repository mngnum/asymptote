include "transforms/base.asy";

// Настройки отображения
include "pens.asy";
include "default.asy";
locale("ru_RU.UTF-8");

import three;
import graph3;

real arrow_size = 2mm;
render = 10;
unitsize(2cm);
currentpicture.keepAspect=true;

// Рисуем косоугольную проекцию на произвольную плоскость
// чаще всего это бывает плоскость Oxy

// Плоскость: нормальный вектор и расстояние от начала координат со знаком минус
// дополнительно мы ее вращаем вокруг нормали, чтобы ракурс обзора подстроить
Plane pl = Plane(
  n=dir(colatitude=0, longitude=0),
  d=1
  ).rotate(theta=-pi/2);

// Точка плоскости, ближайшая к началу координат, будет служить центром локальной системы координат
triple C = pl.project();
Line Cx = Line_from_dir_and_point(pl.u, C);
Line Cy = Line_from_dir_and_point(pl.v, C);
Line Cz = Line_from_dir_and_point(pl.n, C);

// Проецируемая точка
triple P = C + pl.n;
// Направление проекции
real phi = 60;
real theta = 30;
real vartheta = 90 + theta; 
triple a = dir(colatitude=vartheta, longitude=phi);
// Спроецированная точка
triple Pp = parallel_projection(n=pl.n, d=pl.d, a=a, p=P);


// Задаем плоскость в виде прямоугольника
surface PL = surface(graph(pl.plane_as_rectangle(su=2.5, sv=3, p0=pl.v+0.5pl.u), join=Straight)--cycle);

draw(s=PL, nu=1, nv=1,
  surfacepen=paleblue+opacity(.8),
  meshpen=black+0.5bp, light=nolight
);

dot(P, p=black, L=Label("$P$", align=W));
dot(Pp, p=deepblue, L=Label("$P'$", align=NE));

// Проектор в виде пунктирной прямой и стрелка направляющего вектора
draw(P-a--P-0.5a, arrow=Arrow3(size=arrow_size), L=Label("$\vb{a}$", align=NE));
draw(P-a -- Pp + a, p=dotted);

// Проекция проекции точки P на оси локальной системы координат плоскости
triple Ppu = Cx.project(Pp);
triple Ppv = Cy.project(Pp);

draw(Pp -- Ppu, p=0.25bp+dashed);
draw(Pp -- Ppv, p=0.25bp+dashed);
draw(C -- Pp, p=0.25bp+dotted);


dot(Ppu);
dot(Ppv);

// Углы
path3 phi_label = Arc(c=C, v1=C+0.7unit(Ppu - C), v2=C+0.7unit(Pp - C));
path3 vartheta_label = Arc(c=Pp, v1=Pp+0.7unit(C-Pp), v2=Pp+0.7unit(P-Pp));
path3 theta_label = Arc(c=P, v1=P+0.4pl.n, v2=P+0.4unit(a));

draw(
  g=phi_label,
  p=black+0.2bp,
  L=Label("$\varphi$", align=N, position=Relative(0.6)),
  arrow=Arrow3(size=arrow_size)
);

draw(
  g=vartheta_label,
  p=black+0.2bp,
  L=Label("$\vartheta$", align=NW, position=Relative(0.4)),
  arrow=Arrow3(size=arrow_size)
);

draw(
  g=theta_label,
  p=black+0.2bp,
  L=Label("$\theta$", align=NE, position=Relative(0.4)),
  arrow=Arrow3(size=arrow_size)
);

// Рисуем ортогональную тройку — локальную систему координат на плоскости
dot(C, L=Label("$O$", align=NW));
draw(Cx.get_point(-0.5) -- Cx.get_point(1.5), p=heavyred, arrow=Arrow3(size=arrow_size), L=Label("$x$", align=N, position=Relative(0.9)));
draw(Cy.get_point(-0.5) -- Cy.get_point(2), p=heavygreen, arrow=Arrow3(size=arrow_size), L=Label("$y$", align=N, position=Relative(0.9)));
draw(C -- Cz.get_point(1), p=heavyblue, arrow=Arrow3(size=arrow_size), L=Label("$z$", align=E, position=Relative(0.9)));

// Оси координат
// draw(Ox(), start=-2, end=2, p=0.5+heavyred);
// draw(Oy(), start=-2, end=2, p=0.5+heavygreen);
// draw(Oz(), start=0, end=2, p=0.5+heavyblue);