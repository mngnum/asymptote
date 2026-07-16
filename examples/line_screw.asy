import three;

// TODO: заменить на функцию из библиотеки
// Формула Родрига 
triple R(triple a, real theta, triple p) {
  return cos(theta)*p + (1 - cos(theta))*dot(p, a)*a + sin(theta)*cross(a, p);
}

// Часть параллельного переноса
// Rvo + t×Rv, где t = sinθ a⁰ + (1 - cosθ)a×a⁰ + θ⁰a
triple translation(triple a, triple ao, real theta, real thetao) {
  return sin(theta)*ao + (1 - cos(theta))*cross(a, ao) + thetao*a;
}

// Не забываем про условие Плюккера! И вычисляем vo = p×v,
// просто два отдельных вектора задать нельзя
triple v = unit((1, 1, 1));
triple vo = cross((2, 1, 2), v);
triple a = unit((1, 2, -1));
triple ao = cross((0.4, 1.1, 1), a);
// Угол и смещение, повторяем обозначения из бикватернионов
real theta = pi/9;
real thetao = 0;

// Тестируем трансляционную часть, сравнивая с записью через формулу Родрига
// -R(p_0) + p_0 + θ⁰a
assert(
  abs2(
    translation(a, ao, theta, thetao) - 
    (-R(a, theta, cross(a, ao)) + cross(a, ao) + thetao*a))<=realEpsilon,
  "Translation part error!"
);

// Вращение направляющего вектора
triple v_rot = R(a, theta, v);
// Вращение и трансляция вектора момента
triple vo_rot = R(a, theta, vo) + cross(translation(a, ao, theta, thetao), v_rot);
// Альтернативная аналитическая формула, вытащенная из бикватернионов
// Пригодна только для чистого вращения
triple vo_rot_alt = R(a, theta, vo) + sin(theta)*cross(ao, v) + (1-cos(theta))*(dot(ao, v)*a + dot(a, v)*ao);

assert(
  abs2(vo_rot - vo_rot_alt) <= realEpsilon,
  "Testing pure rotation"
);

write(v_rot);
write(vo_rot);
write(vo_rot_alt);