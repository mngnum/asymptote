include "transforms/base.asy";
include "polyhedron.asy";
// Настройки отображения
include "pens.asy";
include "default.asy";

import settings;
import three;
import graph3;

settings.render = 5;
unitsize(5mm);
// currentprojection=obliqueX;
currentpicture.keepAspect=true;

// Рисуем винтовое движение пирамиды

real arrow_size = 5;

// Ось винтового движения
Line A = Line_from_dir_and_point(
  Z, (2, 2, 0)
).normalize_in_place();
real theta = pi/4;
real thetao = 0.5;
int N = 20;

// Матрица винтового движения
transform3 S = screw(A, theta, thetao);

// Пирамида
Polyhedron tetrahedron01 = tetrahedron.clone();

guide3[] trace = {
  tetrahedron01.vertexes[0],
  tetrahedron01.vertexes[1],
  tetrahedron01.vertexes[2],
  tetrahedron01.vertexes[3]
};

for (int i=0; i<N; ++i) {
  for (guide3 g : tetrahedron01.faces_guides_3d()) {
    draw(s=surface(g), nu=1, nv=1,
      surfacepen=lightgray+opacity(.5), meshpen=0.7bp+black,
      light=nolight
    );
    draw(g);
  }
  for (int i=0; i<trace.length; ++i) {
    dot(tetrahedron01.vertexes[i]);
    trace[i] = trace[i] :: tetrahedron01.vertexes[i];
  }
  tetrahedron01.vertexes = S * tetrahedron01.vertexes;
}

for (int i=0; i<trace.length; ++i) {
  draw(trace[i], p=heavyred+1bp);
}

draw(A.po -- A.po + (N+1)*thetao*A.v, arrow=Arrow3(arrow_size), p=heavyblue+1bp);


path3 C = circle(c=A.po, r=5, normal=A.v);
draw(s=surface(C), nu=1, nv=1,
  surfacepen=lightblue+opacity(.2), meshpen=0.7bp+black,
  light=nolight
);
