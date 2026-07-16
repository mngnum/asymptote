// Параллельная проекция точки p на плоскость [n | d] по направлению a, где
// a — направляющий вектор проектора. Важно, что |n| = 1.
triple parallel_projection(triple n, real d, triple a, triple p) {
  return p - (dot(n, p) + d) * a / dot(n, a);
}
triple[] parallel_projection(triple n, real d, triple a, triple[] ps) {
  triple[] res;
  for (triple p : ps) {
    res.push(parallel_projection(n, d, a, p));
  }
  return res;
}

// Центральная (перспективная) проекция точки p
// на плоскость [n|d] из точки e
triple perspective_projection(triple n, real d, triple e, triple p) {
  return ((dot(n, p) + d)*e - (dot(n, e) + d)*p) / dot(n, p - e); 
}
triple[] perspective_projection(triple n, real d, triple e, triple[] ps) {
  triple[] res;
  for (triple p : ps) {
    res.push(perspective_projection(n, d, e, p));
  }
  return res;
}