include "transforms/base.asy";
include "polyhedron.asy";
// Настройки отображения
include "pens.asy";
include "default.asy";

unitsize(3cm);
import three;
import graph3;


pen dot_pen = 0.8mm+black;
pen dashed_pen = dashed+0.25+black;
currentlight = nolight;
currentpen = 0.5bp+black;

// Угол вращения
real theta = radians(120);
// Ось вращения и плоскость вращения
Line A = Line(v=dir(0, 0), vo=O);
Plane P = Plane(n=A.v, d=0);

// Вращаемая точка
Vec4 p = Vec4(dir(45, 0), 1);
// Вращение
Vec4 pp = screw(A, theta, 0)*p;

draw(A, start=0.5, p=heavyred+0.5bp);
label(position=A.po+0.9A.v, L=Label("$\{\vb{a}|\vb{0}\}$", align=W));
draw(P, su=2, sv=1.6, meshpen=0.5+black, surfacepen=surface_blue);

// Исходный радиус вектор
draw(
  g=eo.xyz()--p.xyz(),
  L=Label("$\vb{p}$", align=N, position=Relative(0.7)),
  arrow=Arrow3(5, position=Relative(0.98))
);
// Повернутый радиус вектор
draw(
  g=eo.xyz()--pp.xyz(),
  L=Label("$\vb{p}'$", align=N, position=Relative(0.6)),
  arrow=Arrow3(5, position=Relative(0.98))
);
// Проекция исходного вектора на ось поворота
draw(
  g=eo.xyz()--p.project(A.v).xyz(),
  p=line_thick,
  L=Label("$\vb{p}_{\parallel}$", align=E, position=Relative(0.6)),
  arrow=Arrow3(5, position=Relative(0.98))
);
// Перпендикулярная часть
draw(
  g=(triple)eo--P.project(p),
  p=line_norm, arrow=Arrow3(5),
  L=Label("$\vb{p}_{\perp}$", align=N, position=Relative(0.6))
);
draw(
  g=(triple)eo--P.project(pp),
  p=line_norm, arrow=Arrow3(5),
  L=Label("$\vb{p}^{'}_{\perp}$", align=N, position=Relative(0.6))
);

dot(p, p=dot_pen, L=Label("$P$", align=N));
dot(pp,p=dot_pen, L=Label("$P'$", align=N));

draw((triple)A.project(p)--(triple)p, p=dashed_pen);
draw((triple)A.project(pp)--(triple)pp, p=dashed_pen);
draw((triple)p--P.project(p), p=dashed_pen);
draw((triple)pp--P.project(pp), p=dashed_pen);

dot(A.project(p), p=dot_pen);
dot(P.project(p), p=dot_pen);
dot(P.project(pp), p=dot_pen);

guide3 rotation_arc = arc(c=A.project(p), v1=p, v2=pp, normal=eo, direction=CCW);
guide3 rotation_arc_proj = arc(c=eo, v1=P.project(p), v2=P.project(pp), normal=eo, direction=CCW);
guide3 rotation_arc_theta = arc(c=eo, v1=0.25P.project(p), v2=0.25P.project(pp), normal=eo, direction=CCW);

draw(rotation_arc, p=line_thin);
draw(rotation_arc_proj, p=line_thin);
draw(rotation_arc_theta, p=line_thin);
label(position=0.25dir(65, 90), L=Label("$\theta$"));