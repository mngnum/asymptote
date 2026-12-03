/*
  Центральная (перспективная) проекция точки (p|w) на плоскость [n|d]
  из точки (e|w₀)
*/
Vec4 perspective_projection(triple n, real d, triple e, triple p, real w0=1, real w=1) {
  return Vec4(
    (dot(n, p) + d*w0)*e - (dot(n, e) + d*w)*p,
    dot(n, w0*p - w*e)
  ); 
}

Vec4 perspective_projection(Plane Pl, Vec4 Eye, Vec4 P) {
  return Vec4(
    (dot(Pl.n, P.xyz()) + Pl.d*Eye.w)*Eye.xyz() - (dot(Pl.n, Eye.xyz()) + Pl.d*P.w)*P.xyz(),
    dot(Pl.n, Eye.w*P.xyz() - P.w*Eye.xyz())
  ); 
}

// Перспективная проекция массива точек
Vec4[] perspective_projection( triple n, real d, triple e, triple[] ps, real w0=1, real w=1) {
  Vec4[] res;
  for (triple p : ps) {
    res.push(perspective_projection(n, d, e, p, w0, w));
  }
  return res;
}

/*
  Параллельная проекция точки (p|w) — частный случай перспективной при w₀=0, e=a
*/
Vec4 parallel_projection(triple n, real d, triple a, triple p, real w=1) {
  return Vec4(
    dot(n, a)*p - (dot(n, p) + d*w) * a,
    w*dot(n, a)
  );
}
Vec4[] parallel_projection(triple n, real d, triple a, triple[] ps, real w=1) {
  Vec4[] res;
  for (triple p : ps) {
    res.push(parallel_projection(n, d, a, p, w));
  }
  return res;
}

/*
  Перспективная проекция прямой {v|m} на плоскость [n|d] из центра (e|w₀)
*/
Line perspective_line_projection(triple n, real d, triple e, triple v, triple m, real w0=1) {
  return Line(
    cross(n, cross(e, v)) - w0*cross(n, m),
    d*cross(e, v) - n*dot(e, m) - d*w0*m
  );
}
Line perspective_line_projection(Plane Pl, Line L, Vec4 Eye) {
  return Line(
    -cross(Pl.n, cross(Eye.xyz(), L.v)) + Eye.w*cross(Pl.n, L.vo),
    -Pl.d*cross(Eye.xyz(), L.v) + Pl.n*dot(Eye.xyz(), L.vo) + Pl.d*Eye.w*L.vo
  );
}
// Функция для массива прямых пока представляется бесполезной


/*
  Параллельная проекция прямой {v|m} на плоскость [n|d] из центра (a|0) — частный случай центральной/перспективной проекции
*/
Line parallel_line_projection(triple n, real d, triple a, triple v, triple m) {
  return Line(
    cross(n, cross(a, v)),
    d*cross(a, v) - n*dot(a, m)
  );
}
