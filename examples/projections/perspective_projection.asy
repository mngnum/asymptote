include "transforms/base.asy";
include "polyhedron.asy";

// Настройки отображения
include "pens.asy";
include "default.asy";
locale("ru_RU.UTF-8");

import settings;
import three;
import graph3;

settings.render = 7;
unitsize(1.2cm);
// currentprojection=obliqueX;
currentpicture.keepAspect=true;

// Рисуем перспективную проекцию на заданную плоскость

real arrow_size = 5;

// Плоскость: нормальный вектор и расстояние от начала координат
triple n = dir(colatitude=50, longitude=100);
real d = 2.0;

// Ортонормированная тройка векторов, формирующих на плоскости
// локальную правую систему координат
triple[] nuv = orthogonal_triple(n);
triple u = nuv[1];
triple v = nuv[2];

// Центр проекции
triple a1 = 3d*n + 1v;
triple a2 = 3d*n - 1v;

// Проецируемая пирамида
Polyhedron tetrahedron01 = tetrahedron.clone();
tetrahedron01.vertexes = shift(2d*n+0.5v)*rotate(50, Z)*scale3(0.5)*tetrahedron01.vertexes;
Polyhedron tetrahedron02 = tetrahedron01.clone();
Polyhedron tetrahedron03 = tetrahedron01.clone();
tetrahedron02.vertexes = perspective_projection(n=n,d=-d, e=a1, ps=tetrahedron02.vertexes);
tetrahedron03.vertexes = perspective_projection(n=n,d=-d, e=a2, ps=tetrahedron03.vertexes);

// Задаем плоскость проекции в виде квадрата
guide3 pl = plane(u=1.5u, v=2v, O=-0.5v-0.9u);
// Увеличиваем ее и сдвигаем в местоположение
surface PL = surface(shift(d*n)*scale3(3)*pl);

draw(s=PL, nu=1, nv=1,
  surfacepen=surface_blue,
  meshpen=line_norm, light=nolight
);

// Рисуем центр проекции
dot(a1, p=heavyred+1mm);
dot(a2, p=heavyblue+1mm);

// Рисуем проекторы (делаем это до рисование пирамид, чтобы пирамиды затеняли проекторы)
for (int i=0; i<tetrahedron01.vertexes.length; ++i) {
  draw(a1--tetrahedron02.vertexes[i], p=red+dotted);
  draw(a2--tetrahedron03.vertexes[i], p=blue+dotted);
}

// Исходная пирамида
for (guide3 g : tetrahedron01.faces_guides_3d()) {
  draw(s=surface(g), nu=1, nv=1,
    surfacepen=surface_grey, meshpen=line_thick,
    light=nolight
  );
  draw(g);
}
// Спроецированная №1
for (guide3 g : tetrahedron02.faces_guides_3d()) {
  draw(s=surface(g), nu=1, nv=1,
    surfacepen=invisible, meshpen=invisible,
    light=nolight
  );
  draw(g, p=deepred+1bp);
}

// Спроецированная №2
for (guide3 g : tetrahedron03.faces_guides_3d()) {
  draw(s=surface(g), nu=1, nv=1,
    surfacepen=invisible, meshpen=invisible,
    light=nolight
  );
  draw(g, p=deepblue+1bp);
}

// Рисуем ортогональную тройку
// triple C = d*n;
// draw(
//   g=C--C+u,
//   // L=Label("$\vb{u}$"),
//   p=red,
//   arrow=Arrow3(size=arrow_size)
// );
// draw(
//   g=C--C+v,
//   // L=Label("$\vb{v}$", align=3N, position=EndPoint),
//   p=deepgreen,
//   arrow=Arrow3(size=arrow_size)
// );
// draw(
//   g=C--C+n,
//   // L=Label("$\vb{n}$"),
//   p=heavyblue,
//   arrow=Arrow3(size=arrow_size)
// );