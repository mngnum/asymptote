include "transforms/base.asy";
import three;
locale("ru_RU.UTF-8");

// ==================================
//  Тестирование структуры, реализующей прямую в координатах Плюккера {v|vo}
// ==================================

Line L1 = Line(v=(1,1,1), vo=(1, -1, 0 ));
Line L2 = Line_from_dir_and_point((1, 1, 1), (0, 1, 1));
Line L3 = Line_from_points((2, 1, 1), (0, 1, 1));

write(L1);
write(L2);
write(L3);

assert(
  (L1 * 2 == Line(2*(1,1,1), 2*(1, -1, 0 ))),
  "Error in scalar * Line multiplication!"
);

assert(
  (
    distance(
      Line_from_dir_and_point((1, 0, 0), (0, 1, 0)),
      Line_from_dir_and_point((1, 0, 0), (0, 2, 0))
    ) == 1
  ),
  "Error in parallel lines distance!"
);

assert(
  (
    distance(
      Line_from_points((1, 1, 0), (2, 3, 0)),
      Line_from_points((5, 1, 0), (1, 3, 0))
    ) == 0
  ),
  "Error in coplanar lines distance!"
);

// =================================
// Тестирование винтового движения прямой
// =================================
// Не забываем про условие Плюккера! И вычисляем vo = p×v,
// просто два отдельных вектора задать нельзя
Line L = Line_from_dir_and_point((1, 1, 1), (2, 1, 2));
Line A = Line_from_dir_and_point((1, 2, -1), (0.4, 1.1, 1));
// Угол и смещение, повторяем обозначения из бикватернионов
real theta = pi/9;
real thetao = 0;

// Тестируем винтовое движение, сравнивая с композицией вращения и переноса
// A = {a | ao} — произвольная ось вращения и переноса
// 1. L -> L - po — перенос начала координат в точку на оси вращения, po = a×ao
// 2. L -> R(L, a, θ) — вращение вокруг оси
// теперь ось проходит через O, так что R(L, a, θ) = {R(v, a, θ) | R(vo, a, θ)})
// 3. L -> L + po — перенос назад
// 4. L -> L + θoa — трансляция вдоль оси
assert(
  approx_equal(
    L
    .translate(-A.po)
    .rotate(A.vo, theta)
    .translate(A.po)
    .translate(thetao*unit(A.v)),
    L.screw(A, theta, thetao)
  ),
  "Screw vs composition error!"
);

// протестируем чистое вращение (thetao = 0)
real[][] res = rotate(degrees(theta), A.po, A.v + A.po);
res = res - screw(A, theta, thetao);
assert(
  all(res[0]<sqrt(realEpsilon)) && all(res[1]<sqrt(realEpsilon)) && 
  all(res[2]<sqrt(realEpsilon)) && all(res[3]<sqrt(realEpsilon)),
  "Test of matrix screw formula for {a|ao}"
);

// составим матрицу, как композицию преобразований (в обратном порядке)
res  = shift(thetao*unit(A.v));
res *= shift(A.po);
res *= rotate(angle=degrees(theta), v=A.v);
res *= shift(-A.po);
res = res - screw(A, theta, thetao);
assert(
  all(res[0]<sqrt(realEpsilon)) && all(res[1]<sqrt(realEpsilon)) && 
  all(res[2]<sqrt(realEpsilon)) && all(res[3]<sqrt(realEpsilon)),
  "Test of matrix screw formula for {a|ao}"
);

// Протестируем винтовое движение
thetao = 2;
res  = shift(thetao*unit(A.v));
res *= rotate(degrees(theta), A.po, A.v + A.po);
res = res - screw(A, theta, thetao);
assert(
  all(res[0]<sqrt(realEpsilon)) && all(res[1]<sqrt(realEpsilon)) && 
  all(res[2]<sqrt(realEpsilon)) && all(res[3]<sqrt(realEpsilon)),
  "Test of matrix screw formula for {a|ao}"
);

// Сравним с аналитически вычисленными значениями
Line L = Line_from_dir_and_point((1, 1, 0), (0, 0, 0)).normalize_in_place();
Line A = Line_from_dir_and_point((0, 0, 1), (0, 0, 0));
// Угол и смещение, повторяем обозначения из бикватернионов
real theta = pi/4;
real thetao = 1;

assert(
  approx_equal(
    Line((0, 1, 0), (-1, 0, 0)),
    L.screw(A, theta, thetao)
  ),
  "Translation part error!"
);