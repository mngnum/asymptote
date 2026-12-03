include "transforms/lib.asy";
include "polyhedron.asy";
include "projections.asy";
// Настройки отображения
include "pens.asy";
include "default.asy";
locale("ru_RU.UTF-8");

import three;
import graph3;

settings.render = 3;
unitsize(2cm);
// currentprojection=obliqueX;
currentpicture.keepAspect=true;

// Рисуем параллельную проекцию на заданную плоскость

real arrow_size = 5;

// Плоскость: нормальный вектор и расстояние от начала координат
triple n = dir(colatitude=50, longitude=80);
real d = 2.0;

// Ось проекции
triple a = n;

// Ортонормированная тройка векторов, формирующих на плоскости
// локальную правую систему координат
triple[] nuv = orthogonal_triple(n);
triple u = nuv[1];
triple v = nuv[2];

// Проецируемая пирамида
Polyhedron tetrahedron01 = tetrahedron.clone();
tetrahedron01.vertexes = shift(2d*n+0.5v)*rotate(50, Z)*scale3(0.5)*tetrahedron01.vertexes;
Polyhedron tetrahedron02 = tetrahedron01.clone();
tetrahedron02.vertexes = parallel_projection(n=n,d=-d, a=a, ps=tetrahedron02.vertexes);

// Задаем плоскость проекции в виде квадрата
guide3 pl = plane(u=u, v=v, O=-0.5(u+v));
// Увеличиваем ее в два раза и сдвигаем в местоположение
surface PL = surface(shift(d*n)*scale3(3)*pl);

draw(s=PL, nu=1, nv=1,
  surfacepen=surface_blue,
  meshpen=line_norm, light=nolight
);

// Исходная пирамида
for (guide3 g : tetrahedron01.faces_guides_3d()) {
  draw(s=surface(g), nu=1, nv=1,
    surfacepen=surface_grey, meshpen=line_thick,
    light=nolight
  );
  draw(g);
}
// Спроецированная пирамида
for (guide3 g : tetrahedron02.faces_guides_3d()) {
  draw(s=surface(g), nu=1, nv=1,
    surfacepen=surface_grey, meshpen=line_thick,
    light=nolight
  );
  draw(g);
}

for (int i=0; i<tetrahedron01.vertexes.length; ++i) {
  draw(tetrahedron01.vertexes[i]--tetrahedron02.vertexes[i], p=dotted);
}

// Рисуем ортогональную тройку
triple C = d*(n-0.5(u+v));
draw(C--C+u, p=red, arrow=Arrow3(size=arrow_size), L=Label("$\vb{u}$"));
draw(C--C+v, p=deepgreen, arrow=Arrow3(size=arrow_size), L=Label("$\vb{v}$", align=3N, position=EndPoint));
draw(C--C+n, p=heavyblue, arrow=Arrow3(size=arrow_size), L=Label("$\vb{n}$"));

/*
// Рисуем плоскость Oxy
surface OXY = surface(
  scale3(3)*plane(u=X, v=Y, O=-0.5(X+Y))
);
draw(s=OXY, nu=1, nv=1,
  surfacepen=paleblue+opacity(.5),
  meshpen=black+0.5bp, light=nolight
);

xaxis3(
  pic=currentpicture, //L=Label("$x$", position=EndPoint),
  axis=YZZero, xmin=-2, xmax=3, p=0.5bp+heavyred, ticks=NoTicks3,
  arrow=Arrow3(size=arrow_size), above=false
);
yaxis3(
  pic=currentpicture, //L=Label("$y$", position=EndPoint),
  axis=YZZero, ymin=-2, ymax=3, p=0.5bp+deepgreen,
  ticks=NoTicks3, arrow=Arrow3(size=arrow_size), above=false
);
zaxis3(
  pic=currentpicture, //L=Label("$z$", position=EndPoint),
  axis=YZZero, zmin=-0.5, zmax=3, p=0.5bp+heavyblue,
  ticks=NoTicks3, arrow=Arrow3(size=arrow_size), above=false
);
*/