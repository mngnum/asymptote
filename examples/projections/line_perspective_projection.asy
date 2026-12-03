include "transforms/base.asy";

// Настройки отображения
include "pens.asy";
include "default.asy";
locale("ru_RU.UTF-8");

import three;
import graph3;

real arrow_size = 2mm;
render = 10;
unitsize(1cm);
currentpicture.keepAspect=true;

// Рисуем перспективную проекцию прямой на плоскость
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

// Проецируемая прямая
triple v = rodrigues(p=pl.u, a=pl.v, theta=pi/7);
v = rodrigues(p=v, a=pl.n, theta=pi/6);
Line L = Line_from_dir_and_point(v=v, po=0.5pl.n).normalize_in_place();
// Центр проекции
triple Eye = C + 3pl.n - 1.5pl.v;
// Спроецированная точка
Line Ll = perspective_line_projection(Pl=pl, L=L, Eye=Vec4(Eye, 1)).normalize_in_place();

dot(Eye, L=Label("$E$", align=NW));
draw(L.get_point(-3) -- L.get_point(3), L=Label("$\mathcal{l}$", align=N, position=Relative(0)));
draw(Ll.get_point(-3) -- Ll.get_point(3), p=deepblue, L=Label("$\mathcal{l}'$", align=NE, position=Relative(0)));

for (int i=-3; i<=3; ++i) {
  draw(Eye -- L.get_point(i) -- Ll.get_point(i), p=dotted);
}

// Задаем плоскость в виде прямоугольника
surface PL = surface(graph(pl.plane_as_rectangle(su=6, sv=3, p0=pl.v), join=Straight)--cycle);

draw(s=PL, nu=1, nv=1,
  surfacepen=paleblue+opacity(.8),
  meshpen=black+0.5bp, light=nolight
);

guide3 G = Eye -- L.get_point(3) -- Ll.get_point(3) -- Ll.get_point(-3) -- L.get_point(-3) -- cycle;
surface Proj = surface(G);

draw(s=Proj, nu=1, nv=1,
  surfacepen=palered+opacity(.8),
  meshpen=invisible, light=nolight
);

// Рисуем ортогональную тройку — локальную систему координат на плоскости
// dot(C);
// draw(Cx.get_point(-0.5) -- Cx.get_point(1.5), p=heavyred, arrow=Arrow3(size=arrow_size));
// draw(Cy.get_point(-0.5) -- Cy.get_point(2), p=heavygreen, arrow=Arrow3(size=arrow_size));
// draw(C -- Cz.get_point(1), p=heavyblue, arrow=Arrow3(size=arrow_size));

// Оси координат
// draw(Ox(), start=-2, end=2, p=0.5+heavyred);
// draw(Oy(), start=-2, end=2, p=0.5+heavygreen);
// draw(Oz(), start=0, end=2, p=0.5+heavyblue);