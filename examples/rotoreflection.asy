// Настройки отображения
include "pens.asy";
include "default.asy";

settings.render = 10;

import three;
import graph3;

unitsize(2cm);
currentpicture.keepAspect=true;


// Рисуем зеркальный поворот 

real arrow_size = 5;

// Алгоритм формирования ортогональной тройки векторов по заданному вектору
// Marschner S., Shirley P. Fundamentals of Computer Graphics, p 29
triple[] orthogonal_triple(triple u) {
    triple e, v, w;
    u = unit(u);
    if ( u.x <= u.y && u.x <= u.z) { e = (1, 0, 0); }
    else if (u.y <= u.x && u.y <= u.z) { e = (0, 1, 0); }
    else { e = (0, 0, 1); }
    v = unit(cross(u, e));
    w = unit(cross(u, v));
    return new triple[] {u, v, w};
}

// Рисуем плоскость Oxy
surface OXY = surface(
  scale3(3)*plane(u=X, v=Y, O=-0.5(X+Y))
);
draw(
  s=OXY,
  nu=1,
  nv=1,
  surfacepen=paleblue+opacity(.5),
  meshpen=black+0.5bp,
  light=nolight
);

// Расстояние от начала координат до плоскости
real d = 2;
// Нормальный вектор плоскости
triple n = dir(colatitude=45, longitude=90);
triple[] nuv = orthogonal_triple(n);
triple u = nuv[1];
triple v = nuv[2];

// Точка, которую будем отражать и вращать
triple P = 0.5(X - Y) + Z;
triple Pr = reflect(u=d*n, v=d*n+u, w=d*n+v)*P;
// Ось вращения совпадает по направлению с нормальным вектором плоскости
// однако мы не хотим, чтобы она проходила через начало координат
// Функция rotate может вращать вокруг прямой, проходящей через две произвольные точки (аргументы u и v), поэтому мы можем задать прямую, перпендикулярную плоскости отражения и вращать вокруг нее. Для этого используем направляющие вектора плоскости u и v, вычисленные выше.
// Первую точку A1 получим из начала координат трансляцией на 0.5(u-v)
// Вторую точку A2 получим из первой трансляцией на 3n
triple A1 = shift(0.5(u-v))*O;
triple A2 = shift(5n)*A1;
triple Prr = rotate(angle=120, u=A1, v=A2)*Pr;
// Теперь на оси вращения нужно выбрать точку, через которую мы нарисуем круг, который будет изображать плоскость вращения. Чтобы найти эту точку, мы должны спроецировать исходную точку на прямую A1--A2.
// Используем формулу Center = (v×(A1×v) + (Pr, v)v)/||v||^2, v = A2-A1
triple V = A2 - A1;
triple Center = (cross(V, cross(A1, V)) + dot(Pr, V)*V)/abs2(V);

write("P=", P);
write("Pr=", Pr);
write("Prr=", Prr);
write("Center=", Center);

// Рисуем плоскость отражения
surface mirror = surface(
  shift(d*n)*scale3(3)*plane(u=u, v=v, O=-0.5(u+v))
);
draw(
  s=mirror,
  nu=1,
  nv=1,
  surfacepen=lightgrey+opacity(.5),
  meshpen=black+0.5bp,
  light=nolight
);


// draw(O--d*n);
dot(d*n, p=deepblue+1mm);
// Нормаль к плоскости и два ее направляющих вектора
draw(d*n--d*n+n, p=heavyblue, arrow=Arrow3(size=arrow_size));
draw(d*n--d*n+u, p=heavyred, arrow=Arrow3(size=arrow_size));
draw(d*n--d*n+v, p=deepgreen, arrow=Arrow3(size=arrow_size));
// Ось вращения (направляющий вектор совпадает с нормалью к плоскости)
draw(A1--A2, p=red, arrow=Arrow3(size=arrow_size));
// Проекция точки A1 на плоскость
dot(A1-(dot(n, A1)-d)*n, p=red+1mm);
// Точка, отражение и перпендикуляр
dot(P);
dot(Pr);
// Повернутый вариант
dot(Prr);
// Рисуем плоскость вращения в виде круга
dot(Center, p=red+1mm);
draw(
  s=surface(circle(c=Center, r=1, normal=n)),
  nu=1,
  nv=1,
  surfacepen=palered+opacity(.5),
  meshpen=black+0.5bp,
  light=nolight
);
// Рисуем дугу окружности поворота
draw(arc(c=Center, v1=Pr, v2=Prr, direction=CCW), arrow=Arrow3(size=arrow_size));
// Рисуем радиусы
draw(Center--Pr, p=dashed);
draw(Center--Prr, p=dashed);
// Проекция точки на плоскость
dot(P-(dot(n, P)-d)*n);
draw(P--Pr);
// Проекция точки на Oxy
draw(P--(P.x, P.y, 0), p=dashed);
draw((P.x, P.y, 0)--(P.x, 0, 0), p=dashed);
draw((P.x, P.y, 0)--(0, P.y, 0), p=dashed);


xaxis3(
  pic=currentpicture, //L=Label("$x$", position=EndPoint),
  axis=YZZero, xmin=-2, xmax=2.5, p=0.5bp+heavyred, ticks=NoTicks3,
  arrow=Arrow3(size=arrow_size), above=false
);
yaxis3(
  pic=currentpicture, //L=Label("$y$", position=EndPoint),
  axis=YZZero, ymin=-2, ymax=2.5, p=0.5bp+deepgreen,
  ticks=NoTicks3, arrow=Arrow3(size=arrow_size), above=false
);
zaxis3(
  pic=currentpicture, //L=Label("$z$", position=EndPoint),
  axis=YZZero, zmin=-.5, zmax=4, p=0.5bp+heavyblue,
  ticks=NoTicks3, arrow=Arrow3(size=arrow_size), above=false
);