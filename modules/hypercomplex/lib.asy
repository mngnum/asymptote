// Алгоритм формирования ортогональной тройки векторов по заданному вектору
// Marschner S., Shirley P. Fundamentals of Computer Graphics, p 29
triple[] orthogonal_triple(triple u) {
    triple e, v, w;
    u = unit(u);
    if ( u.x <= u.y && u.x <= u.z) { e = (1, 0, 0); }
    else if (u.y <= u.x && u.y <= u.z) { e = (0, 1, 0); }
    else { e = (0, 0, 1); }

    v = unit(cross((0, 0, 1), u));
    w = unit(cross(u, v));

    return new triple[] {u, v, w};
}