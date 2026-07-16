import three;
import graph3;

struct Polyhedron {
  // Вершины
  triple[] vertexes;
  // Грани
  int[][] faces;
  // Количество вершин
  int length;

  // Конструктор
  void operator init(triple[] vertexes, int[][] faces) {
    this.vertexes = vertexes;
    this.faces = faces;
    this.length = vertexes.length;
  }

  // Из obj файла, игнорируя все, кроме v и f
  void operator init (string file_name) {
    file datafile = input(file_name).word().line();
    
    while (!eof(datafile)) {
      string[] data = datafile;
      if (data[0] == 'g') { 
        write(data[1]);
      }
      // Вершины
      if (data[0] == 'v') {
        this.vertexes.push(((real)data[1], (real)data[2], (real)data[3]));
      }
      // Грани
      int[] face = {0, 0, 0};
      if (data[0] == 'f') {
        // Грани могут задаваться как одним треугольником, так и веером из треугольников
        // A B C D E --> (A, B, C), (A, C, D), (A, D, E)
        int vi;
        // Первый треугольник из веера (A, B, C)
        vi = (int)split(data[1], '/')[0];
        face[0] = vi-1;
        vi = (int)split(data[2], '/')[0];
        face[1] = vi-1;
        vi = (int)split(data[3], '/')[0];
        face[2] = vi-1;
        this.faces.push(copy(face));
        // A, C, D <-> 0, 2, 3; A, D, E <-> 0, 3, 4 
        for (int i=3; i<data.length-1; ++i) {
          vi = (int)split(data[i], '/')[0];
          face[1] = vi-1;
          vi = (int)split(data[i+1], '/')[0];
          face[2] = vi-1;
          this.faces.push(copy(face));
        }  
      }
    } 
  }

  // Создании копии многогранника
  Polyhedron clone() {
    return Polyhedron(this.vertexes, this.faces);
  }

  // Распечатка вершин
  void print_vertexes(file f=stdout) {
    write(file=f, s="№,x,y,z", suffix=endl);
    for (int i=0; i<this.vertexes.length; ++i) {
      string s = string(i) + ", ";
      s += string(this.vertexes[i].x) + ", ";
      s += string(this.vertexes[i].y) + ", ";
      s += string(this.vertexes[i].z);
      write(file=f, s=s, suffix=endl);
    }
  }
  // Распечатка граней
  void print_faces(file f=stdout) {
    for (int i=0; i<this.faces.length; ++i) {
      string s = string(i);
      for (int j=0; j<this.faces[i].length; ++j) {
        s += ',' + string(this.faces[i][j]);
      }
      write(file=f, s=s, suffix=endl);
    }
  }

  // Контур граней в трехмерном виде
  guide3[] faces_guides_3d() {
    guide3[] g;
    for(int[] face : this.faces) {
      g.push(graph(this.vertexes[face], join=operator --)--cycle);
    }
    return g;
  }

  // Простая функция для рисования многогранника
  void draw(material surfacepen, pen meshpen, light light=nolight) {
    for (guide3 g : this.faces_guides_3d()) {
        draw(s=surface(g, planar=true), nu=1, nv=1,
        surfacepen=surfacepen, meshpen=meshpen,
        light=light
      );
      draw(g, p=meshpen);
    }
  }

  // Преобразование с помощью аффинного преобразования в виде матрицы 4x4
  // проективные преобразования применять нельзя, так как вершины это Vec3
  Polyhedron map(real[][] M) {
    assert(M.length == 4, "Матрица должна быть 4x4!");
    assert(M[0].length == 4, "Матрица должна быть 4x4!");
    this.vertexes = M * this.vertexes;
    return this;
  }

}


// Единичный куб
Polyhedron cube = Polyhedron(
	vertexes = new triple[]{
    (0, 0, 0), // 0
    (0, 1, 0), // 1
    (1, 1, 0), // 2
    (1, 0, 0), // 3
    (0, 0, 1), // 4
    (0, 1, 1), // 5
    (1, 1, 1), // 6
    (1, 0, 1), // 7
  },
	faces = new int[][]{
		{0, 4, 5, 1}, //0
		{0, 3, 7, 4}, //1
		{3, 2, 6, 7}, //2
		{2, 1, 5, 6}, //3
		{0, 1, 2, 3}, //4
		{6, 5, 4, 7}, //5
	}
);

// Куб с отсеченной вершиной из примера 3-13
// Роджерс Д., Адамс А. Математические основы машинной графики

Polyhedron cube_frust = Polyhedron(
	vertexes = new triple[]{
    (0, 0, 1),
    (1, 0, 1),
    (1, 0.5, 1),
    (0.5, 1, 1),
    (0, 1, 1),
    (0, 0, 0),
    (1, 0, 0),
    (1, 1, 0),
    (0, 1, 0),
    (1, 1, 0.5),
  },
	faces = new int[][]{
		{0, 1, 2, 3, 4},
		{0, 4, 8, 5},
		{6, 5, 8, 7},
		{1, 6, 7, 9, 2},
		{2, 9, 3},
		{5, 6, 1, 0},
		{4, 3, 9, 7, 8},
	}
);

// пирамида с квадратным основанием
Polyhedron pyramid_old = Polyhedron(
	vertexes = new triple[]{
    (1, 0, 1), // 0
    (-1, 0, 1), // 1
    (-1, 0, -1), // 2
    (1, 0, -1), // 3
    (0, 2, 0), // 4
  },
	faces = new int[][]{
		{0, 1, 2, 3},
		{0, 1, 4},
		{1, 2, 4},
		{2, 3, 4},
		{3, 0, 4},
	}
);

// пирамида квадратным основанием
Polyhedron pyramid = Polyhedron(
	vertexes = new triple[]{
    (0, 0, 0), // 0
    (1, 0, 0), // 1
    (1, 1, 0), // 2
    (0, 1, 0), // 3
    (0.5, 0.5, sqrt(2)/2), // 4
  },
	faces = new int[][]{
		{0, 1, 2, 3},
		{0, 1, 4},
		{1, 2, 4},
		{2, 3, 4},
		{3, 0, 4},
	}
);

// Тетраэдр
// треугольник в основании
guide triangle=polygon(3);
Polyhedron tetrahedron = Polyhedron(
	vertexes = new triple[]{
    // Точки основания
    (point(triangle, 0).x, point(triangle, 0).y, 0),//0
    (point(triangle, 1).x, point(triangle, 1).y, 0),//1
    (point(triangle, 2).x, point(triangle, 2).y, 0),//2
    // Вершина
    (0, 0, sqrt(2/3)*abs(point(triangle,1)-point(triangle,0)))//3
  },
	faces = new int[][]{
    {0, 2, 1},
    {0, 1, 3},
    {1, 2, 3},
    {2, 0, 3},
  }
);