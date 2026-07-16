import three;
import "hypercomplex/dualquaternion.asy" as dualquaternion;

locale("ru_RU.UTF-8");

// Формула Родрига для тестирования чистого вращения
triple R(triple a, real theta, triple p) {
  return cos(theta)*p + (1 - cos(theta))*dot(p, a)*a + sin(theta)*cross(a, p);
}

/*
  Винтовое движение прямой вокруг оси a + ε a⁰
  ! Для прямой должно выполняться условие Плюккера (a, a⁰) = 0 и (v, v⁰) = 0
  Поэтому нельзя просто взять два любых вектора a, a⁰ (соответственно v, v⁰)
  Поэтому мы зададим точку, через которую проходит прямая, а момент
  вычислим через точку и направляющий вектор p×v
*/
triple v = unit((1, 1, 1));
triple vo = cross((2, 1, 2), v);
triple a = Z;
triple ao = cross(O, a);
// Дуальный угол, задающий поворот и смещение
Dual Theta = Dual(pi/4, 1);

DualQuaternion L = screw(v, vo); // Винт, который задает прямую
DualQuaternion A = screw(a, ao); // Винт — ось винтового движения

// Винтовая формула Родрига--Гамильтона
ScrewMotion RH_screw = RodriguesHamilton(Theta=Theta, A=A);
// Сендвич формула для вращения прямой
ScrewMotion LS_screw = LineSandwichFormula(Theta=Theta, A=A);

// Проверяем, что обе формулы дают одинаковый результат
assert(
  approx_equal(RH_screw(L), LS_screw(L)),
  "Dual Quaternions screw motion test"
);

/*
Протестируем чистое вращения, сравнив сендвич формулу с аналитической формулой.
Мы не выводили аналитическую формулу для общего винтового движения, поэтому для общего винтового движения тестировать нечего. Однако можно сравнить с формулой {Rv | Rvo + t×Rv}, где 
*/
// Не забываем про условие Плюккера! И вычисляем vo = p×v
Dual Theta = Dual(pi/4, 0);
triple v = unit((1, 1, 1));
triple vo = cross((2, 1, 2), v);
triple a = unit((1, 2, -1));
triple ao = cross((0.4, 1.1, 1), a);

DualQuaternion L = screw(v, vo); // Винт, который задает прямую
DualQuaternion A = screw(a, ao); // Винт — ось винтового движения

ScrewMotion LS_screw = LineSandwichFormula(Theta=Theta, A=A);

// Крутим аналитической формулой, отдельно направляющий вектор
// отдельно момент прямой. Используем формулу Родрига
triple v_rot  = R(a, Theta.a, v);
triple vo_rot = R(a, Theta.a, vo) + sin(Theta.a)*cross(ao, v) + (1-cos(Theta.a))*(dot(ao, v)*a + dot(a, v)*ao);

// Крутим дуальным кватернионом
DualQuaternion L_rot = LS_screw(L);


assert(
  abs2(v_rot-vec(L_rot.q))<realEpsilon,
  "Analytical vs Sandwich: v part"
);
assert(
  abs2(vo_rot-vec(L_rot.qo))<realEpsilon,
  "Analytical vs Sandwich: vo part"
);

write(v_rot-vec(L_rot.q));
write(vo_rot);
write(vec(L_rot.qo));