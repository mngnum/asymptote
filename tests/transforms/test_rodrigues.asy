import three;
include "transforms/lib.asy";
locale("ru_RU.UTF-8");

real theta = 30;
triple a = (1, 1, 1);
triple b = (-1, 2, 1);

triple p = (1, 2, 3);

triple pp =  rotate(theta, a) * p;
triple ppp = rotate(theta, a, b) * p;

write(ppp);
write(rodrigues(p, b-a, cross(a, b), radians(theta)));

assert(
  approx_equal(pp, rodrigues(p, a, radians(theta))),
  "Error in main Rodrigues formula"
);
assert(
  approx_equal(pp, rodrigues(p, Tan(theta/2)*unit(a))),
  "Error in Rodrigues formula for tan(theta/2)a"
);

assert(
  approx_equal(pp, rodrigues_hamilton(p, lambda=Sin(theta/2)*unit(a), lambda0=Cos(theta/2))),
  "Error in Rodrigues-Hamilton formula"
);

assert(
  approx_equal(ppp, rodrigues(p, b-a, cross(a, b), radians(theta))),
  "Error for Rodrigues formula for {a|ao}"
);

real[][] res = skew(a)*skew(a) - operator_product(a, a) + abs2(a)*identity(3);
assert(
  all(res[0]<sqrt(realEpsilon)) && 
  all(res[1]<sqrt(realEpsilon)) && 
  all(res[2]<sqrt(realEpsilon)),
  "Test of skew and operator_product functions"
  );

real[][] res = rotate(theta, a, b) - rodrigues(theta=radians(theta), a=b-a, ao=cross(a, b));
assert(
  all(res[0]<sqrt(realEpsilon)) && 
  all(res[1]<sqrt(realEpsilon)) && 
  all(res[2]<sqrt(realEpsilon)) &&
  all(res[3]<sqrt(realEpsilon)),
  "Test of matrix Rodrigues formula for {a|ao}"
);

real[][] res = rotate(theta, a) - rodrigues(theta=radians(theta), a=a, ao=(0,0,0));
assert(
  all(res[0]<sqrt(realEpsilon)) && 
  all(res[1]<sqrt(realEpsilon)) && 
  all(res[2]<sqrt(realEpsilon)) &&
  all(res[3]<sqrt(realEpsilon)),
  "Test of matrix Rodrigues formula for {p|0}"
);