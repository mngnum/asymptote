include "transforms/base.asy";
include "polyhedron.asy";
// Настройки отображения
include "pens.asy";
include "default.asy";
locale("ru_RU.UTF-8");

import three;
import graph3;

settings.render = 5;
unitsize(2cm);
// currentprojection=obliqueX;

currentpicture.keepAspect=true;
currentlight = nolight;
// currentpen = surface_red;
real arrow_size = 5;

// Полярные координаты направляющего вектора v
real theta = 20;
real phi = 90;
// Расстояние от плоскости до начала координат
real d = 4;
triple v = dir(colatitude=theta, longitude=phi);
triple p = -X+Y;
// Ось вращения и плоскость отражения
// v = n — направляющий вектор оси равен нормальному вектору плоскости 
Line A = Line_from_dir_and_point(v, p);
Plane P = Plane(n=v, d=-d);

// Исходный тетраэдр
Polyhedron tetrahedron01 = tetrahedron.clone();
transform3 init = screw(A=Ox(), theta=radians(-theta), thetao=0);
init = screw(A=A, theta=0, thetao=1) * init;
tetrahedron01.map(init);

Polyhedron tetrahedron02 = tetrahedron01.clone();

// Отражение относительно плоскости
transform3 Rf= P.reflect();
tetrahedron02.map(Rf);

Polyhedron tetrahedron03 = tetrahedron02.clone();

// Вращение вокруг оси
transform3 R = screw(A=A, theta=0.9pi, thetao=0);
tetrahedron03.map(R);


triple T1V0 = tetrahedron01.vertexes[0];
triple T1V1 = tetrahedron01.vertexes[1];
triple T1V2 = tetrahedron01.vertexes[2];
triple T1V3 = tetrahedron01.vertexes[3];

triple T2V0 = tetrahedron02.vertexes[0];
triple T2V1 = tetrahedron02.vertexes[1];
triple T2V2 = tetrahedron02.vertexes[2];
triple T2V3 = tetrahedron02.vertexes[3];

triple T3V0 = tetrahedron03.vertexes[0];
triple T3V1 = tetrahedron03.vertexes[1];
triple T3V2 = tetrahedron03.vertexes[2];
triple T3V3 = tetrahedron03.vertexes[3];

// Центр вращения плоскости основания
triple C012 = A.project(T2V1);
// Центр вращения макушки
triple C3 = A.project(T2V3);

// Рисуем дугу окружности поворота
draw(arc(c=C012, v1=T2V0, v2=T3V0, normal=A.v, direction=CCW), arrow=Arrow3(size=arrow_size));
// draw(arc(c=C012, v1=T2V1, v2=T3V1, normal=A.v, direction=CCW), arrow=Arrow3(size=arrow_size));
// draw(arc(c=C012, v1=T2V2, v2=T3V2, normal=A.v, direction=CCW), arrow=Arrow3(size=arrow_size));
draw(arc(c=C3, v1=T2V3, v2=T3V3, direction=CCW), arrow=Arrow3(size=arrow_size));

// Рисуем радиусы
draw(C012--T2V0, p=dashed);
draw(C012--T3V0, p=dashed);
// Макушка
draw(C3--T2V3, p=dashed);
draw(C3--T3V3, p=dashed);

dot(C3);
dot(C012);

draw(T1V0 -- T2V0);
draw(T1V1 -- T2V1);
draw(T1V2 -- T2V2);
draw(T1V3 -- T2V3);

draw(
  s=surface(circle(c=C3, r=2.5, normal=A.v)),
  nu=1,
  nv=1,
  surfacepen=palered+opacity(.5),
  meshpen=black+0.1bp,
  light=nolight
);

// Рисуем пирамиду
tetrahedron01.draw(surfacepen=surface_blue, meshpen=line_thick);
tetrahedron02.draw(surfacepen=surface_blue, meshpen=line_thick);
tetrahedron03.draw(surfacepen=surface_blue, meshpen=line_thick);

// Рисуем плоскость и ось  
draw(A, end=8, p=1bp+heavyred);
draw(P, p0=A.project(), su=6, sv=5, meshpen=line_norm, surfacepen=surface_red);
// draw(Oxy(), su=3, sv=3, meshpen=line_norm, surfacepen=surface_red);
// draw_nuv(P);
// Точка пересечения оси и плоскости
dot((triple)meet(A, P));

// xaxis3(
//   pic=currentpicture, //L=Label("$x$", position=EndPoint),
//   axis=YZZero, xmin=-2, xmax=2.5, p=0.5bp+heavyred, ticks=NoTicks3,
//   arrow=Arrow3(size=arrow_size), above=false
// );
// yaxis3(
//   pic=currentpicture, //L=Label("$y$", position=EndPoint),
//   axis=YZZero, ymin=-2, ymax=2.5, p=0.5bp+deepgreen,
//   ticks=NoTicks3, arrow=Arrow3(size=arrow_size), above=false
// );
// zaxis3(
//   pic=currentpicture, //L=Label("$z$", position=EndPoint),
//   axis=YZZero, zmin=-.5, zmax=2, p=0.5bp+heavyblue,
//   ticks=NoTicks3, arrow=Arrow3(size=arrow_size), above=false
// );