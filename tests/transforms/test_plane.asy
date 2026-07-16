include "transforms/base.asy";
locale("ru_RU.UTF-8");

triple n = (1, 1, 1);
real d = 2;
triple p1 = (0, 1, 1);
triple p2 = (1, 0, 1);
triple p3 = (0.2, 1, 0.1);

Plane P1 = Plane(n, d);
Plane P2 = Plane(p1, p2, p3);


// Построение плоскости по прямой и направлению
triple v = dir(colatitude=50, longitude=45);
Line L1 = Line_from_dir_and_point(v, (1, 1, 1));
Plane P3 = Plane(L=L1, u=Z);
Plane P4 = Plane(L=L1, u=Vec4(Z, 2));

assert(
  dot(P1.n, P1.u) < sqrt(realEpsilon),
  "n not orthogonal to u!"
);
assert(
  dot(P2.n, P2.u) < sqrt(realEpsilon),
  "n not orthogonal to u!"
);

assert(
  dot(P1.n, P1.v) < sqrt(realEpsilon),
  "n not orthogonal to v!"
);
assert(
  dot(P2.n, P2.v) < sqrt(realEpsilon),
  "n not orthogonal to v!"
);

assert(
  approx_equal(Oxz().rotate(X, pi/2), Oxy()),
  "Oxz rotation around X by pi/2"
);
assert(
  approx_equal(Oxz().rotate(Y, pi/3), Oxz()),
  "Oxz rotation around Y by any angle"
);

assert(
  approx_equal(Oxy().rotate(X, -pi/2), Oxz()),
  "Oxy rotation around X by pi/2"
);
assert(
  approx_equal(Oxy().rotate(Y, pi/2), Oyz()),
  "Oxy rotation around Y by pi/2"
);