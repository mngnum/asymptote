// Зависит от 
// Vec4.asy
// lib.asy (формула Родрига)
struct Line {
  restricted triple v;
  restricted triple vo;
  restricted triple po;

  void operator init (triple v, triple vo) {
    this.v = v;
    this.vo = vo;
    assert(
      !approx_equal(v, vo),
      "The Plucker condition is not fulfilled!"
    );
    this.po = cross(v, vo) / abs2(v);
  }

  void operator init (triple v) {
    this.v = v;
    this.vo = (0, 0, 0);
    this.po = (0, 0, 0);
  }

  void operator init (Vec4 p1, Vec4 p2) {
    assert(
      !approx_equal(p1, p2),
      "Identical points are given!"
    );
    this.v = p1.w * p2.triple() - p2.w * p1.triple();
    this.vo = cross(p1.triple(), p2.triple());
    this.po = cross(this.v, this.vo) / abs2(this.v);
  }

  Line copy() {
    return Line(this.v, this.vo);
  }

  autounravel Line Line_from_dir_and_point(triple v, triple po) {
    return Line(v, cross(po, v));
  }

  autounravel Line Line_from_points(triple p1, triple p2) {
    return Line(p2-p1, cross(p1, p2));
  }

  triple direction() {
    return this.v;
  }

  triple moment() {
    return this.vo;
  }

  // Сложение с вектором <=> чистая трансляция
  autounravel Line operator + (Line L, triple t) {
    return Line(L.v, L.vo + cross(t, L.v));
  }

  // Произведение на число
  autounravel Line operator * (real a, Line L) {
    return Line(a*L.v, a*L.vo);
  }
  autounravel Line operator * (Line L, real a) {
    return Line(a*L.v, a*L.vo);
  }
  // Деление на скаляр справа
  autounravel Line operator / (Line L, real a) {
    assert(
      (abs(a) > realEpsilon),
      "Division by zero!"
    );
    return Line(L.v / a, L.vo / a);
  }

  // Направленное расстояние между прямой и началом координат
  real distance() {
    return abs(this.vo) / abs(this.v);
  }

  // Расстояние между прямой и точкой
  real distance(triple p) {
    if ( abs(this.vo) < realEpsilon) {
      return infinity;
    }
    return abs(cross(this.v, p) + this.vo) / abs(this.v);
  }

  // Проверка на равенство прямых
  autounravel bool operator == (Line L1, Line L2) {
    return (L1.v==L2.v) && (L1.vo==L2.vo);
  }

  Line normalize() {
    assert(
      (abs(this.v) > realEpsilon),
      "Normalization is not possible for lines on infinity!"
    );
    return Line(this.v, this.vo) / abs(this.v);
  }

  Line normalize_in_place() {
    assert(
      (abs(this.v) > realEpsilon),
      "Normalization is not possible for lines on infinity!"
    );
    real absv = abs(this.v);
    this.v /= absv;
    this.vo /= absv;
    this.po = cross(v, vo);
    return this;
  }

  // проекция точки на прямую формула G.a
  Vec4 project(triple p=(0, 0, 0)) {
    return Vec4(
      cross(this.v, this.vo) + dot(p, this.v)*this.v,
      dot(this.v, this.v)
    );
  }

  // Параметрическое уравнение прямой
  triple get_point(real t) {
    return this.project() + t * this.v;
  }

  // ----------------- Движения прямой ------------------------------------
  // Параллельный перенос на вектор t
  Line translate(triple t) {
    this.v = this.v;
    this.vo = this.vo + cross(t, this.v);
    this.po = cross(v, vo) / abs2(v);
    return this;
  }

  // вращение вокруг оси, проходящей через начало координат
  Line rotate(triple a, real theta) {
    a = unit(a);
    this.v  = rodrigues(p=this.v, a=a, theta=theta);
    this.vo = rodrigues(p=this.vo, a=a, theta=theta);
    this.po = cross(v, vo) / abs2(v);
    return this;
  }

  // Винтовое движение вокруг оси вращения, заданной в виде прямой A
  // угол поворота theta, расстояние переноса thetao
  Line screw(Line A, real theta, real thetao) {
    Line a = A.normalize();
    triple t = sin(theta)*a.vo + (1 - cos(theta))*cross(a.v, a.vo) + thetao*a.v;
    this.v  = rodrigues(p=this.v, a=a.v, theta=theta);
    this.vo = rodrigues(p=this.vo, a=a.v, theta=theta) + cross(t, this.v);
    this.po = cross(v, vo) / abs2(v);
    return this;
  }

  // ------------ Несобственные движения прямой ---------------------------
  // Отражение относительно плоскости Vec4 (не можем из-за циклических зависимостей использовать здесь структуру Plane)
  Line reflect(Vec4 P) {
    triple v = this.v;
    this.v = reflect(P.xyz(), this.v);
    this.vo = this.v + 2P.w*cross(v, P.xyz());
    this.po = cross(this.v, this.vo) / abs2(this.v);
    return this;
  }

  // Проверка на равенство двух прямых с учетом некоторой погрешности величины tol
  autounravel bool approx_equal (Line L1, Line L2, real tol=sqrt(realEpsilon)){
    bool test = true;
    test = test && (abs( L1.v -  L2.v) <= tol);
    test = test && (abs(L1.vo - L2.vo) <= tol);
    return test;
  }

  autounravel void write(Line L) {
    write(L.v, suffix=none);
    write(", ", L.vo);
  }
}

// оси координат
Line Ox() {return Line((1, 0, 0), (0, 0, 0));}
Line Oy() {return Line((0, 1, 0), (0, 0, 0));}
Line Oz() {return Line((0, 0, 1), (0, 0, 0));}

/* Взаимный момент M двух прямых. 
1) M = 0 --- прямые лежат в одной плоскости.
2) M > 0 --- правый поворот от l1 к l2.
3) M < 0 ---  левый поворот от l1 к l2.
*/
// Взаимный момент двух прямых
real moment(Line L1, Line L2) {
  return dot(L1.v, L2.vo) + dot(L2.v, L1.vo);
}

// Направленное расстояние между двумя прямыми
real distance(Line L1, Line L2) {
  real M = moment(L1, L2);
  if(abs(M) <= realEpsilon) {
    // Прямые лежат в одной плоскости (компланарны)
    if (abs(cross(L1.v, L2.v)) <= realEpsilon) {
      // Прямые параллельны
      return abs(L1.distance() - L2.distance());
    } else {
      // Прямые пересекаются, поэтому возвращаем ноль
      return 0;
    }
  } else {
    return M / abs(cross(L1.v, L2.v));
  }
  write("Unreachable!");
}

// Расстояние между прямой и точкой
real distance(Line L, triple p) {
  return L.distance(p);
}
real distance(triple p, Line L) {
  return L.distance(p);
}

// проекция точки на прямую формула G.a
Vec4 project(Line L, triple p) {
  return L.project(p);
}
Vec4 project(triple p, Line L) {
  return L.project(p);
}

// TODO: Сомнительная формула, переделать
Vec4 meet(Line L1, Line L2) {
  return Vec4(
    cross(L1.vo, L2.vo),
    dot(L2.v, L1.vo)
  );
}

// Точки основания общего перпендикуляра двух прямых
triple[] common_perpendicular(Line L1, Line L2) {
  return new triple[] {
    (cross(L1.vo, cross(L2.v, cross(L2.v, L1.v))) + dot(L2.vo, cross(L1.v, L2.v))*L1.v) / dot(cross(L1.v, L2.v), cross(L1.v, L2.v)),
    (cross(L2.vo, cross(L1.v, cross(L1.v, L2.v))) + dot(L1.vo, cross(L2.v, L1.v))*L2.v) / dot(cross(L1.v, L2.v), cross(L1.v, L2.v))
  };
}


// Формула Родрига для поворота точки вокруг произвольной оси A = {a|ao}
triple rodrigues(triple p, Line A, real theta) {
  Line A = A.normalize();
  return rodrigues(p, A.v, theta) + sin(theta)*A.vo + (1-cos(theta))*cross(A.v, A.vo);
}
// Проективная матрица винтового движения точки
real[][] screw(Line A, real theta, real thetao) {
  Line A = A.normalize();
  real[][] R = rodrigues(theta=theta, a=A.v);
  triple t = sin(theta) * A.vo + (1 - cos(theta))*cross(A.v, A.vo) + thetao*A.v;
  return new real[][] {
    {R[0][0], R[0][1], R[0][2], t.x},
    {R[1][0], R[1][1], R[1][2], t.y},
    {R[2][0], R[2][1], R[2][2], t.z},
    {0, 0, 0, 1}
  };
}

import three;
// Рисуем прямую 
void draw(Line L, real start=-1, real end=1, real arrow_size=5, pen p=0.5+heavyred) {
  dot(L.po, p=p);
  draw(L.po+start*L.v -- L.po+end*L.v, p=p, arrow=Arrow3(arrow_size));
}